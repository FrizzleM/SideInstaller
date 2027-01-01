// This file was made using https://github.com/Dadoum/Sideloader as a reference.
// I'm planning on redoing this later to better handle entitlements, extensions, etc, but it will do for now

use crate::SideloadError;
use crate::dev::app_ids::{AppId, AppIdsApi};
use crate::dev::developer_session::DeveloperSession;
use crate::dev::teams::DeveloperTeam;
use crate::sideload::bundle::Bundle;
use crate::sideload::cert_identity::CertificateIdentity;
use crate::sideload::sign_as::{Signer, fit_app_ids};
use aes_gcm::{AeadInOut, Aes256Gcm, KeyInit, Nonce};
use rootcause::option_ext::OptionExt;
use rootcause::prelude::*;
use sha2::{Digest, Sha256};
use std::fs::File;
use std::path::{Path, PathBuf};
use tokio::io::AsyncWriteExt;
use tracing::{info, warn};
use zip::ZipArchive;

/// Where AltStore looks for its pairing file (`Bundle.pairingFileURL`).
const ALT_PAIRING_FILE: &str = "ALTPairingFile.dat";

pub struct Application {
    pub bundle: Bundle,
    unpacked: Unpacked,
}

/// The folder an IPA was unpacked into, deleted when this is dropped, so that
/// signing that stops partway, or is dropped while it waits for Apple, leaves
/// nothing behind. Empty for an app that's signed where it already was, and
/// once [`Application::into_bundle_dir`] has handed the folder over.
struct Unpacked(Option<PathBuf>);

impl Drop for Unpacked {
    fn drop(&mut self) {
        if let Some(dir) = self.0.take() {
            let _ = std::fs::remove_dir_all(dir);
        }
    }
}

/// The first bytes of an AppleDouble file (`._name`), what macOS writes for a
/// file's extended attributes when it zips one.
const APPLE_DOUBLE: [u8; 4] = [0x00, 0x05, 0x16, 0x07];

/// Takes out of an extracted app what a sideloaded install can't carry or macOS
/// added: its Apple Watch app, unless `keep_watch` (watchOS takes no free Apple
/// ID's from the iPhone's copy, so one that isn't sent to a Watch itself only
/// uses up App IDs), and AppleDouble files. Only in the copy extracted from an
/// IPA.
fn leave_out_extras(app: &Path, keep_watch: bool) -> Result<(), Report> {
    let watch = app.join("Watch");
    if watch.is_dir() && !keep_watch {
        std::fs::remove_dir_all(&watch).context("Failed to leave out the Apple Watch app")?;
        info!("Left out the app's Apple Watch app");
    }
    let removed = remove_apple_double(app);
    if removed > 0 {
        info!("Left out {removed} AppleDouble file(s) macOS added to the IPA");
    }
    Ok(())
}

fn remove_apple_double(dir: &Path) -> usize {
    let Ok(entries) = std::fs::read_dir(dir) else {
        return 0;
    };
    let mut removed = 0;
    for entry in entries.flatten() {
        let path = entry.path();
        match entry.file_type() {
            Ok(t) if t.is_dir() => removed += remove_apple_double(&path),
            Ok(t) if t.is_file()
                && entry.file_name().to_string_lossy().starts_with("._")
                && is_apple_double(&path) =>
            {
                if std::fs::remove_file(&path).is_ok() {
                    removed += 1;
                }
            }
            _ => {}
        }
    }
    removed
}

fn is_apple_double(path: &Path) -> bool {
    let mut head = [0u8; 4];
    File::open(path)
        .and_then(|mut f| std::io::Read::read_exact(&mut f, &mut head))
        .is_ok()
        && head == APPLE_DOUBLE
}

/// The bits of an entry's mode an extracted file keeps: read, write and
/// execute for its owner, group and others. Its setuid, setgid and sticky bits
/// are left out: iOS refuses them in an app's container, which stopped
/// `ZipArchive::extract` with "Operation not permitted" (SideInstaller#119),
/// and no app needs them.
const KEPT_MODE: u32 = 0o777;

/// Extracts `archive` into `dir` as `ZipArchive::extract` does, setting only
/// `KEPT_MODE`'s bits of each file's mode, and always letting the owner read
/// and write it: signing rewrites files, and a read-only one (as a Windows
/// zip's read-only attribute comes out) would stop it. zip's own extract sets
/// the whole mode. As there, a path that would leave `dir`, by `..` or through
/// a symbolic link extracted before it, is refused. A link that could lead out
/// of `dir` is left out, which zip's extract doesn't do: see
/// [`link_stays_inside`].
fn extract_archive<R: std::io::Read + std::io::Seek>(
    archive: &mut ZipArchive<R>,
    dir: &Path,
) -> Result<(), Report> {
    use std::io::Read;

    let root = dir.canonicalize().context("Failed to find the extraction directory")?;
    let mut modes = Vec::new();
    for index in 0..archive.len() {
        let mut entry = archive.by_index(index).context("Failed to read the archive's entry")?;
        let Some(name) = entry.enclosed_name() else {
            bail!(SideloadError::InvalidBundle(format!(
                "The archive's entry {} would land outside the app",
                entry.name()
            )));
        };
        let out = root.join(name);
        let parent = out.parent().unwrap_or(&root).to_path_buf();
        if !stays_inside(&root, &parent) {
            bail!(SideloadError::InvalidBundle(format!(
                "The archive's entry {} goes through a link out of the app",
                entry.name()
            )));
        }
        std::fs::create_dir_all(&parent).context("Failed to create a folder of the app")?;
        // A link an earlier entry left under this name would take the write
        // elsewhere.
        if std::fs::symlink_metadata(&out).is_ok_and(|meta| meta.is_symlink()) {
            std::fs::remove_file(&out).context("Failed to replace a link in the app")?;
        }
        if entry.is_dir() {
            std::fs::create_dir_all(&out).context("Failed to create a folder of the app")?;
        } else if entry.is_symlink() {
            let mut target = String::new();
            entry
                .read_to_string(&mut target)
                .context("Failed to read a link in the archive")?;
            // Where the link really is: its entry's path may go through a link
            // to a folder nearer the root.
            let depth = parent
                .canonicalize()
                .ok()
                .and_then(|real| real.strip_prefix(&root).ok().map(|below| below.components().count()))
                .ok_or_else(|| {
                    SideloadError::InvalidBundle(format!(
                        "The archive's entry {} goes through a link out of the app",
                        entry.name()
                    ))
                })?;
            if !link_stays_inside(&target, depth) {
                warn!(
                    "Left out the link {}: its target {target:?} could be outside the app",
                    entry.name()
                );
                continue;
            }
            #[cfg(unix)]
            std::os::unix::fs::symlink(&target, &out).context("Failed to create a link in the app")?;
            // Where links can't be made, the file holds its target, as zip does.
            #[cfg(not(unix))]
            std::fs::write(&out, target).context("Failed to write a file of the app")?;
        } else {
            let mut file = File::create(&out).context("Failed to create a file of the app")?;
            std::io::copy(&mut entry, &mut file).context("Failed to write a file of the app")?;
            if let Some(mode) = entry.unix_mode() {
                modes.push((out, mode));
            }
        }
    }
    #[cfg(unix)]
    for (path, mode) in modes {
        use std::os::unix::fs::PermissionsExt;
        std::fs::set_permissions(&path, std::fs::Permissions::from_mode(mode & KEPT_MODE | 0o600))
            .context("Failed to set a file's permissions")?;
    }
    Ok(())
}

/// True when a link to `target`, in a folder `depth` folders below the
/// extraction root, can only lead to somewhere under that root. Signing writes
/// `Info.plist`, `embedded.mobileprovision` and `ALTCertificate.p12` by name
/// into the app, following links, and the upload reads every file the same way:
/// a link out of the folder (four `..` from `Payload/X.app` reach SideInstaller's
/// own container) would have those overwrite, or send to the device, a file
/// that isn't the app's.
///
/// The target has to be relative, with every `..` before its first name and no
/// more of them than `depth`, which is the form of the links a bundle carries
/// (`Versions/Current/X`, `A`, `../Shared`). A `..` after a name isn't followed
/// from where it's written but from where that name leads, once it is a link
/// itself, so `a/../../x` can't be judged by reading it, and can't be judged by
/// following it either while later entries and signing still add to the app.
/// Without one, a target goes up from the folder the link is really in, by real
/// folders, and then only down, through names that are files, folders or links
/// held to the same rule, so it stays under the root whatever is added later.
/// An empty target leads nowhere and can't be made into a link.
fn link_stays_inside(target: &str, depth: usize) -> bool {
    use std::path::Component;

    if target.is_empty() {
        return false;
    }
    let mut ups = 0;
    let mut named = false;
    for component in Path::new(target).components() {
        match component {
            Component::CurDir => {}
            Component::ParentDir if !named => ups += 1,
            Component::Normal(_) => named = true,
            _ => return false,
        }
    }
    ups <= depth
}

/// True when the deepest part of `path` that exists is inside `root` once its
/// links are followed, so creating the rest of it can't land outside.
fn stays_inside(root: &Path, path: &Path) -> bool {
    let mut existing = path;
    loop {
        if let Ok(real) = existing.canonicalize() {
            return real.starts_with(root);
        }
        match existing.parent() {
            Some(parent) => existing = parent,
            None => return false,
        }
    }
}

impl Application {
    /// Opens the `.app` folder at `path`, or unpacks the IPA there into a
    /// folder of its own, `<temp>/<uuid>_extracted`: named after the IPA, two
    /// signings of files with the same name would delete each other's app.
    /// The folder goes with the `Application` unless
    /// [`into_bundle_dir`](Self::into_bundle_dir) keeps it. An IPA's Apple Watch
    /// app is left out.
    pub fn new(path: PathBuf) -> Result<Self, Report> {
        Self::open(path, false)
    }

    /// [`new`](Self::new), with an IPA's Apple Watch app left in when
    /// `keep_watch` is set, to be signed for a Watch.
    pub fn open(path: PathBuf, keep_watch: bool) -> Result<Self, Report> {
        if !path.exists() {
            bail!(SideloadError::InvalidBundle(
                "Application path does not exist".to_string(),
            ));
        }

        let mut bundle_path = path.clone();
        let mut unpacked = Unpacked(None);

        if path.is_file() {
            let temp_path =
                std::env::temp_dir().join(format!("{}_extracted", uuid::Uuid::new_v4()));
            std::fs::create_dir_all(&temp_path).context("Failed to create temporary directory")?;
            unpacked.0 = Some(temp_path.clone());

            let file = File::open(&path).context("Failed to open application archive")?;
            let mut archive =
                ZipArchive::new(file).context("Failed to open application archive")?;
            extract_archive(&mut archive, &temp_path)
                .context("Failed to extract application archive")?;

            let payload_folder = temp_path.join("Payload");
            if payload_folder.exists() && payload_folder.is_dir() {
                let app_dirs: Vec<_> = std::fs::read_dir(&payload_folder)
                    .context("Failed to read Payload directory")?
                    .filter_map(Result::ok)
                    .filter(|entry| entry.file_type().map(|ft| ft.is_dir()).unwrap_or(false))
                    .filter(|entry| entry.path().extension().is_some_and(|ext| ext == "app"))
                    .collect();
                if app_dirs.len() == 1 {
                    bundle_path = app_dirs[0].path();
                    leave_out_extras(&bundle_path, keep_watch)?;
                } else if app_dirs.is_empty() {
                    bail!(SideloadError::InvalidBundle(
                        "No .app directory found in Payload".to_string(),
                    ));
                } else {
                    bail!(SideloadError::InvalidBundle(
                        "Multiple .app directories found in Payload".to_string(),
                    ));
                }
            } else {
                bail!(SideloadError::InvalidBundle(
                    "No Payload directory found in the application archive".to_string(),
                ));
            }
        }
        let bundle = Bundle::new(bundle_path)?;

        Ok(Application { bundle, unpacked })
    }

    /// The app's folder, handed to the caller: an IPA's unpacked copy is no
    /// longer deleted with the `Application`, and is the caller's to delete.
    pub fn into_bundle_dir(mut self) -> PathBuf {
        self.unpacked.0 = None;
        self.bundle.bundle_dir
    }

    pub fn get_special_app(&self) -> Option<SpecialApp> {
        let bundle_id = self.bundle.bundle_identifier().unwrap_or("");
        let special_app = match bundle_id {
            "com.rileytestut.AltStore" => Some(SpecialApp::AltStore),
            "com.SideStore.SideStore" => Some(SpecialApp::SideStore),
            "app.stik.store" => Some(SpecialApp::StikStore),
            _ => None,
        };
        if special_app.is_some() {
            return special_app;
        }

        if self
            .bundle
            .frameworks()
            .iter()
            .any(|f| f.bundle_identifier().unwrap_or("") == "com.SideStore.SideStore")
        {
            return Some(SpecialApp::SideStoreLc);
        }

        self.livecontainer().map(|_| SpecialApp::LiveContainer)
    }

    /// Which LiveContainer the app is: 1, or 2 or 3 for the extra copies it
    /// makes of itself; `None` for any other app. They go by their bundle IDs
    /// and, under another one, by the URL schemes they open each other with.
    pub fn livecontainer(&self) -> Option<u8> {
        let name = match self.bundle.bundle_identifier() {
            Some(id) => id.strip_prefix("com.kdt.").unwrap_or("").to_lowercase(),
            None => String::new(),
        };
        let types = self.bundle.app_info.get("CFBundleURLTypes").and_then(plist::Value::as_array);
        let schemes = types
            .into_iter()
            .flatten()
            .filter_map(|t| t.as_dictionary()?.get("CFBundleURLSchemes")?.as_array())
            .flatten()
            .filter_map(plist::Value::as_string);
        std::iter::once(name.as_str()).chain(schemes).find_map(|name| match name {
            "livecontainer" => Some(1),
            "livecontainer2" => Some(2),
            "livecontainer3" => Some(3),
            _ => None,
        })
    }

    pub fn main_bundle_id(&self) -> Result<String, Report> {
        let str = self
            .bundle
            .bundle_identifier()
            .ok_or_report()
            .context("Failed to get main bundle identifier")?
            .to_string();

        Ok(str)
    }

    pub fn main_app_name(&self) -> Result<String, Report> {
        let str = self
            .bundle
            .bundle_name()
            .ok_or_report()
            .context("Failed to get main app name")?
            .to_string();

        Ok(str)
    }

    pub fn update_bundle_id(
        &mut self,
        main_app_bundle_id: &str,
        main_app_id_str: &str,
    ) -> Result<(), Report> {
        let extensions = self.bundle.app_extensions_mut();
        for ext in extensions.iter_mut() {
            if let Some(id) = ext.bundle_identifier() {
                if !(id.starts_with(main_app_bundle_id) && id.len() > main_app_bundle_id.len()) {
                    bail!(SideloadError::InvalidBundle(format!(
                        "Extension {} is not part of the main app bundle identifier: {}",
                        ext.bundle_name().unwrap_or("Unknown"),
                        id
                    )));
                } else {
                    ext.set_bundle_identifier(&format!(
                        "{}{}",
                        main_app_id_str,
                        &id[main_app_bundle_id.len()..]
                    ));
                }
            }
        }
        self.bundle.set_bundle_identifier(main_app_id_str);
        self.name_watch_apps(main_app_bundle_id, main_app_id_str);

        Ok(())
    }

    /// Registers the App IDs of `signers` (see [`signers`](Self::signers)) the
    /// team doesn't have yet, and returns every one's, in the same order.
    ///
    /// When Apple lets the team register fewer than that, extensions and Watch
    /// apps take App IDs the team has under the app's that nothing here uses:
    /// an app that got the App ID of one that's gone finds its extensions' there
    /// too ([`fit_app_ids`]).
    pub async fn register_app_ids(
        &mut self,
        dev_session: &mut DeveloperSession,
        team: &DeveloperTeam,
        signers: &mut Vec<Signer>,
    ) -> Result<Vec<AppId>, Report> {
        let listing = dev_session
            .list_app_ids(team, None)
            .await
            .context("Failed to list app IDs for the developer team")?;
        let has = |listed: &[AppId], identifier: &str| listed.iter().any(|a| a.identifier == identifier);
        let missing = |signers: &[Signer]| {
            signers.iter().filter(|s| !has(&listing.app_ids, &s.identifier)).count()
        };

        // Apple can report a negative quota. Skip the check then (upstream 769e386):
        // add_app_id still fails with Apple's own error if IDs really run out.
        if let Some(available) = listing.available_quantity {
            match usize::try_from(available) {
                Ok(available) => {
                    let listed: Vec<&str> = listing.app_ids.iter().map(|a| a.identifier.as_str()).collect();
                    if fit_app_ids(signers, &listed, available) {
                        self.take_identifiers(signers);
                    }
                    let needed = missing(signers);
                    if needed > available {
                        bail!(
                            "Not enough available app IDs. {needed} are required, but only {available} are available."
                        );
                    }
                }
                Err(_) => warn!(
                    "Apple reports {available} available app IDs; skipping the quota check ({} to register)",
                    missing(signers)
                ),
            }
        }

        // With nothing new to register, the first listing is already current.
        let listed = if missing(signers) == 0 {
            listing.app_ids
        } else {
            for signer in signers.iter().filter(|s| !has(&listing.app_ids, &s.identifier)) {
                dev_session
                    .add_app_id(team, &signer.name, &signer.identifier, None)
                    .await?;
            }
            dev_session.list_app_ids(team, None).await?.app_ids
        };
        let app_ids = signers
            .iter()
            .map(|signer| {
                listed
                    .iter()
                    .find(|app_id| app_id.identifier == signer.identifier)
                    .cloned()
                    .ok_or_else(|| {
                        report!("App ID {} not found in registered app IDs", signer.identifier)
                    })
            })
            .collect::<Result<Vec<_>, _>>()?;

        info!("Registered app IDs");
        Ok(app_ids)
    }

    pub async fn apply_special_app_behavior(
        &mut self,
        special: &Option<SpecialApp>,
        app_groups: &[String],
        cert: &CertificateIdentity,
        device_udid: Option<&str>,
        pairing_file: Option<&[u8]>,
    ) -> Result<(), Report> {
        self.set_app_groups(special.as_ref(), app_groups);
        let Some(special) = special.as_ref() else {
            return Ok(());
        };

        self.set_alt_info(special, device_udid);

        if matches!(
            special,
            SpecialApp::SideStoreLc
                | SpecialApp::SideStore
                | SpecialApp::AltStore
                | SpecialApp::StikStore
        ) {
            info!("Injecting certificate for {}", special);

            let target_bundle =
                match special {
                    SpecialApp::SideStoreLc => self.bundle.frameworks_mut().iter_mut().find(|fw| {
                        fw.bundle_identifier().unwrap_or("") == "com.SideStore.SideStore"
                    }),
                    _ => Some(&mut self.bundle),
                };

            if let Some(target_bundle) = target_bundle {
                let id_key = match special {
                    SpecialApp::StikStore => "MachineID",
                    _ => "ALTCertificateID",
                };
                let cert_file_name = match special {
                    SpecialApp::StikStore => "Certificate.p12",
                    _ => "ALTCertificate.p12",
                };
                target_bundle.app_info.insert(
                    id_key.to_string(),
                    plist::Value::String(cert.get_serial_number()),
                );

                let p12_bytes = cert
                    .as_p12(&cert.machine_id)
                    .await
                    .context("Failed to encode cert as p12")?;
                let alt_cert_path = target_bundle.bundle_dir.join(cert_file_name);

                let mut file = tokio::fs::File::create(&alt_cert_path)
                    .await
                    .context(format!("Failed to create {}", cert_file_name))?;
                file.write_all(&p12_bytes)
                    .await
                    .context(format!("Failed to write {}", cert_file_name))?;
            }
        }

        if matches!(special, SpecialApp::AltStore) {
            self.bundle_pairing_file(pairing_file, &cert.machine_id).await?;
        }
        Ok(())
    }

    /// Puts the device's pairing file into AltStore's bundle as AltServer does,
    /// so setting up a Remote AltServer (AltStore Classic 2.3) skips pairing.
    /// AltStore decrypts it once signed in, with the machine identifier of the
    /// certificate named by `ALTCertificateID`, which is `machine_id` here.
    /// Upstream 4f7fb39 (iLoader 2.3.6).
    async fn bundle_pairing_file(
        &self,
        pairing_file: Option<&[u8]>,
        machine_id: &str,
    ) -> Result<(), Report> {
        let Some(pairing_file) = pairing_file else {
            info!("No pairing file to bundle into AltStore; it pairs on its own instead");
            return Ok(());
        };
        if machine_id.is_empty() {
            warn!(
                "The certificate has no machine identifier, so AltStore couldn't decrypt a \
                 pairing file; not bundling one"
            );
            return Ok(());
        }

        info!("Bundling the pairing file into AltStore for Remote AltServer");
        let sealed = seal_pairing_file(pairing_file, machine_id)?;
        tokio::fs::write(self.bundle.bundle_dir.join(ALT_PAIRING_FILE), sealed)
            .await
            .context(format!("Failed to write {}", ALT_PAIRING_FILE))?;
        Ok(())
    }

    /// `ALTAppGroups`, where an app made to be sideloaded reads what its app
    /// groups are called now, as AltServer writes it. AltStore-family apps
    /// always look there; any other gets it when it came with groups of its own,
    /// which are listed first, since one that takes the first looks for its own.
    fn set_app_groups(&mut self, special: Option<&SpecialApp>, app_groups: &[String]) {
        let mut listed: Vec<plist::Value> =
            app_groups.iter().map(|group| plist::Value::String(group.clone())).collect();
        match special {
            Some(SpecialApp::SideStoreLc | SpecialApp::SideStore | SpecialApp::AltStore) => {}
            Some(SpecialApp::LiveContainer) => return,
            _ if listed.len() > 1 => listed.rotate_left(1),
            _ => return,
        }
        if listed.is_empty() {
            return;
        }
        let app_groups = plist::Value::Array(listed);
        self.bundle.app_info.insert("ALTAppGroups".to_string(), app_groups.clone());
        // Each extension reads the group from its own Info.plist. The widget
        // in AltStore and in SideStore releases up to 0.7.0-alpha opens the
        // shared database through it; without it, it opens an empty one in
        // its own container. Upstream c23db68 (iLoader 2.3.6).
        self.bundle.change_parts(|part| {
            part.app_info.insert("ALTAppGroups".to_string(), app_groups.clone());
        });
    }

    /// The other Info.plist values AltStore-family apps read about their
    /// install, as AltServer writes them.
    fn set_alt_info(&mut self, special: &SpecialApp, device_udid: Option<&str>) {
        // AltStore registers this UDID with the team when it signs in and signs
        // apps for it, so without the right one it can't install anything to
        // this device. The IPA carries whichever UDID it was built with.
        // Upstream dd44258 (iLoader 2.3.6) writes "ALTDeviceId", which AltStore
        // doesn't read.
        if matches!(special, SpecialApp::AltStore) {
            if let Some(device_udid) = device_udid {
                self.bundle.app_info.insert(
                    "ALTDeviceID".to_string(),
                    plist::Value::String(device_udid.to_string()),
                );
            } else {
                warn!(
                    "No device UDID to give AltStore; it keeps the ALTDeviceID it shipped with"
                );
            }
        }
    }
}

/// Seals `pairing_file` the way AltServer does for `ALTPairingFile.dat`:
/// AES-256-GCM under SHA-256 of the machine identifier, laid out as CryptoKit's
/// `AES.GCM.SealedBox.combined` (12-byte nonce, ciphertext, 16-byte tag), which
/// AltStore opens with `SealedBox(combined:)`.
fn seal_pairing_file(pairing_file: &[u8], machine_id: &str) -> Result<Vec<u8>, Report> {
    let key = Sha256::digest(machine_id.as_bytes());
    let cipher = Aes256Gcm::new(&key);
    let nonce_bytes: [u8; 12] = rand::random();

    let mut ciphertext = pairing_file.to_vec();
    cipher
        .encrypt_in_place(&Nonce::from(nonce_bytes), &[], &mut ciphertext)
        .map_err(|e| report!("Failed to encrypt the pairing file: {e}"))?;

    let mut sealed = Vec::with_capacity(nonce_bytes.len() + ciphertext.len());
    sealed.extend_from_slice(&nonce_bytes);
    sealed.extend_from_slice(&ciphertext);
    Ok(sealed)
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum SpecialApp {
    SideStore,
    SideStoreLc,
    LiveContainer,
    AltStore,
    StikStore,
}

// impl display
impl std::fmt::Display for SpecialApp {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            SpecialApp::SideStore => write!(f, "SideStore"),
            SpecialApp::SideStoreLc => write!(f, "SideStore+LiveContainer"),
            SpecialApp::LiveContainer => write!(f, "LiveContainer"),
            SpecialApp::AltStore => write!(f, "AltStore"),
            SpecialApp::StikStore => write!(f, "StikStore"),
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const GROUP: &str = "group.com.rileytestut.AltStore.TEAMID";

    /// An `.app` with a widget extension, in its own temp directory that goes
    /// away with it.
    struct TestApp {
        root: PathBuf,
        app: Application,
    }

    impl TestApp {
        fn new(info: &[(&str, &str)]) -> Self {
            let root =
                std::env::temp_dir().join(format!("isideload-test-{}", uuid::Uuid::new_v4()));
            let app_dir = root.join("Test.app");
            let widget_dir = app_dir.join("PlugIns").join("Widget.appex");
            std::fs::create_dir_all(&widget_dir).unwrap();

            let write_info = |dir: &PathBuf, entries: &[(&str, &str)]| {
                let mut dict = plist::Dictionary::new();
                for (key, value) in entries {
                    dict.insert(key.to_string(), (*value).into());
                }
                plist::to_file_xml(dir.join("Info.plist"), &dict).unwrap();
            };
            write_info(&app_dir, info);
            write_info(&widget_dir, &[("CFBundleIdentifier", "com.example.app.widget")]);

            let app = Application::new(app_dir).unwrap();
            TestApp { root, app }
        }

        fn main_value(&self, key: &str) -> Option<&plist::Value> {
            self.app.bundle.app_info.get(key)
        }

        fn widget_value(&self, key: &str) -> Option<&plist::Value> {
            self.app.bundle.app_extensions()[0].app_info.get(key)
        }
    }

    impl Drop for TestApp {
        fn drop(&mut self) {
            let _ = std::fs::remove_dir_all(&self.root);
        }
    }

    fn groups() -> plist::Value {
        plist::Value::Array(vec![GROUP.into()])
    }

    /// An Info.plist that holds only a bundle ID.
    fn info_plist(bundle_id: &str) -> Vec<u8> {
        let mut dict = plist::Dictionary::new();
        dict.insert("CFBundleIdentifier".into(), bundle_id.into());
        let mut out = Vec::new();
        plist::to_writer_xml(&mut out, &dict).unwrap();
        out
    }

    /// An IPA with an Apple Watch app and what macOS added (Nightflix's
    /// newest has `Payload/._Nightflix.app` beside its app): the app alone is
    /// signed, a `._` file that isn't AppleDouble kept.
    #[test]
    fn leaves_out_the_watch_app_and_apple_double_files() {
        use std::io::Write;
        let root = std::env::temp_dir().join(format!("isideload-extras-{}", uuid::Uuid::new_v4()));
        std::fs::create_dir_all(&root).unwrap();
        let ipa = root.join("Extras.ipa");
        let mut zip = zip::ZipWriter::new(File::create(&ipa).unwrap());
        let double = [&APPLE_DOUBLE[..], &[0, 2, 0, 0][..], &[0u8; 40][..]].concat();
        for (name, data) in [
            ("Payload/T.app/Info.plist", info_plist("com.example.t")),
            ("Payload/._T.app", double.clone()),
            ("Payload/T.app/._Info.plist", double.clone()),
            ("Payload/T.app/._keep", b"not AppleDouble".to_vec()),
            ("__MACOSX/Payload/T.app/._Info.plist", double.clone()),
            ("Payload/T.app/Watch/W.app/Info.plist", info_plist("com.example.t.watchkitapp")),
        ] {
            zip.start_file(name, zip::write::SimpleFileOptions::default()).unwrap();
            zip.write_all(&data).unwrap();
        }
        zip.finish().unwrap();

        let app = Application::new(ipa.clone()).unwrap();
        let dir = app.bundle.bundle_dir.clone();
        assert_eq!(app.bundle.bundle_identifier(), Some("com.example.t"));
        assert!(!dir.join("Watch").exists());
        assert!(!dir.join("._Info.plist").exists());
        assert!(dir.join("._keep").exists());

        // The Watch app stays for one that's signed for a Watch too.
        let app = Application::open(ipa.clone(), true).unwrap();
        assert!(app.bundle.has_watch_app());
        assert!(app.bundle.bundle_dir.join("Watch/W.app/Info.plist").exists());
        assert!(!app.bundle.bundle_dir.join("._Info.plist").exists());
        let _ = std::fs::remove_dir_all(&root);
    }

    /// Writes `entries` to an IPA in a new temp directory, then ORs `extra`
    /// into the mode the central directory gives the entry named `marked`,
    /// which `SimpleFileOptions::unix_permissions` can't set. Returns the
    /// directory and the IPA.
    fn ipa_with(entries: &[(&str, &[u8], u32)], marked: &str, extra: u32) -> (PathBuf, PathBuf) {
        use std::io::Write;
        let root = std::env::temp_dir().join(format!("isideload-modes-{}", uuid::Uuid::new_v4()));
        std::fs::create_dir_all(&root).unwrap();
        let ipa = root.join("Modes.ipa");
        let mut zip = zip::ZipWriter::new(File::create(&ipa).unwrap());
        for (name, data, mode) in entries {
            let options = zip::write::SimpleFileOptions::default().unix_permissions(*mode);
            zip.start_file(*name, options).unwrap();
            zip.write_all(data).unwrap();
        }
        zip.finish().unwrap();

        // Central directory header: signature, …, name length at 28, external
        // attributes (mode << 16) at 38, name at 46.
        let mut bytes = std::fs::read(&ipa).unwrap();
        let mut at = 0;
        let mut patched = false;
        while let Some(found) = bytes[at..].windows(4).position(|w| w == b"PK\x01\x02") {
            let header = at + found;
            let name_len = u16::from_le_bytes([bytes[header + 28], bytes[header + 29]]) as usize;
            if &bytes[header + 46..header + 46 + name_len] == marked.as_bytes() {
                let attrs = u32::from_le_bytes(bytes[header + 38..header + 42].try_into().unwrap());
                bytes[header + 38..header + 42].copy_from_slice(&(attrs | extra << 16).to_le_bytes());
                patched = true;
            }
            at = header + 4;
        }
        assert!(patched, "no central directory entry for {marked}");
        std::fs::write(&ipa, bytes).unwrap();
        (root, ipa)
    }

    /// SideInstaller issue #119: an IPA whose binary carries setuid and setgid
    /// stopped with "Operation not permitted", iOS refusing those bits in the
    /// app's container. They're left out now, and a read-only file comes out
    /// writable by its owner, as signing needs.
    #[test]
    fn extracts_without_setuid_setgid_or_read_only_modes() {
        use std::os::unix::fs::PermissionsExt;
        let info = info_plist("com.example.t");
        let (root, ipa) = ipa_with(
            &[
                ("Payload/T.app/Info.plist", &info, 0o644),
                ("Payload/T.app/T", b"binary", 0o755),
                ("Payload/T.app/ReadOnly.txt", b"text", 0o444),
            ],
            "Payload/T.app/T",
            0o7000,
        );
        let mut archive = zip::ZipArchive::new(File::open(&ipa).unwrap()).unwrap();
        let stored = archive.by_name("Payload/T.app/T").unwrap().unix_mode().unwrap();
        assert_eq!(stored & 0o7777, 0o7755);
        drop(archive);

        let app = Application::new(ipa.clone()).unwrap();
        let dir = app.bundle.bundle_dir.clone();
        let mode = |name: &str| std::fs::metadata(dir.join(name)).unwrap().permissions().mode() & 0o7777;
        assert_eq!(mode("T"), 0o755);
        assert_eq!(mode("ReadOnly.txt"), 0o644);
        assert_eq!(mode("Info.plist"), 0o644);
        assert_eq!(std::fs::read(dir.join("T")).unwrap(), b"binary");
        let _ = std::fs::remove_dir_all(&root);
    }

    /// Two IPAs with the same file name (an app installed here while it's
    /// installed on another iPhone, or refreshed) are unpacked apart, and an
    /// app that isn't handed over leaves nothing behind.
    #[test]
    fn unpacks_each_ipa_into_a_folder_of_its_own() {
        let info = info_plist("com.example.t");
        let entry = "Payload/T.app/Info.plist";
        let (root, ipa) = ipa_with(&[(entry, &info, 0o644)], entry, 0);
        let first = Application::new(ipa.clone()).unwrap();
        let second = Application::new(ipa.clone()).unwrap();
        let unpacked = |app: &Application| {
            app.bundle.bundle_dir.parent().unwrap().parent().unwrap().to_path_buf()
        };
        let (gone, kept) = (unpacked(&first), unpacked(&second));
        assert_ne!(gone, kept);
        for dir in [&gone, &kept] {
            // SideInstaller recognizes what to clean up by these two.
            assert_eq!(dir.parent().unwrap(), std::env::temp_dir());
            assert!(dir.to_string_lossy().ends_with("_extracted"));
        }

        drop(first);
        assert!(!gone.exists());
        let app = second.into_bundle_dir();
        assert_eq!(app, kept.join("Payload").join("T.app"));
        assert!(app.join("Info.plist").is_file());

        // An app that's already a folder is signed there, and stays there.
        drop(Application::new(app.clone()).unwrap());
        assert!(app.join("Info.plist").is_file());
        let _ = std::fs::remove_dir_all(&kept);
        let _ = std::fs::remove_dir_all(&root);
    }

    /// An IPA that turns out not to hold an app is cleaned up after, too.
    #[test]
    fn a_failed_unpacking_leaves_nothing_behind() {
        let marker = format!("marker-{}", uuid::Uuid::new_v4());
        let (root, ipa) = ipa_with(&[(&marker, b"no app here", 0o644)], &marker, 0);
        assert!(Application::new(ipa.clone()).is_err());
        let left = std::fs::read_dir(std::env::temp_dir())
            .unwrap()
            .flatten()
            .any(|entry| entry.path().join(&marker).exists());
        assert!(!left);
        let _ = std::fs::remove_dir_all(&root);
    }

    /// An entry can't be written through a link that leads out of the app. The
    /// archive can't make such a link any more, so one is put in the folder
    /// first to reach the refusal; the archive's own is left out, and what was
    /// to go through it lands in the app.
    #[cfg(unix)]
    #[test]
    fn refuses_to_write_through_a_link_out_of_the_app() {
        use std::io::Write;
        let root = std::env::temp_dir().join(format!("isideload-link-{}", uuid::Uuid::new_v4()));
        let outside = root.join("outside");
        std::fs::create_dir_all(&outside).unwrap();
        let ipa = root.join("Link.ipa");
        let mut zip = zip::ZipWriter::new(File::create(&ipa).unwrap());
        let options = zip::write::SimpleFileOptions::default();
        zip.add_symlink("Payload/T.app/out", outside.to_string_lossy(), options).unwrap();
        // A link that stays inside works as before.
        zip.add_symlink("Payload/T.app/Current", "Versions/A", options).unwrap();
        zip.start_file("Payload/T.app/out/Evil/evil.txt", options).unwrap();
        zip.write_all(b"evil").unwrap();
        zip.finish().unwrap();

        // The same file with no link entry before it, which would replace
        // the one put here.
        let through = root.join("Through.ipa");
        let mut zip = zip::ZipWriter::new(File::create(&through).unwrap());
        zip.start_file("Payload/T.app/out/Evil/evil.txt", options).unwrap();
        zip.write_all(b"evil").unwrap();
        zip.finish().unwrap();
        let planted = root.join("planted");
        std::fs::create_dir_all(planted.join("Payload/T.app")).unwrap();
        std::os::unix::fs::symlink(&outside, planted.join("Payload/T.app/out")).unwrap();
        let mut archive = zip::ZipArchive::new(File::open(&through).unwrap()).unwrap();
        assert!(extract_archive(&mut archive, &planted).is_err());
        assert!(!outside.join("Evil").exists());

        let unpacked = root.join("unpacked");
        std::fs::create_dir_all(&unpacked).unwrap();
        let mut archive = zip::ZipArchive::new(File::open(&ipa).unwrap()).unwrap();
        extract_archive(&mut archive, &unpacked).unwrap();
        let app = unpacked.join("Payload/T.app");
        assert!(is_link(&app.join("Current")));
        assert!(!is_link(&app.join("out")));
        assert_eq!(std::fs::read(app.join("out/Evil/evil.txt")).unwrap(), b"evil");
        assert!(!outside.join("Evil").exists());
        let _ = std::fs::remove_dir_all(&root);
    }

    /// Extracts an archive of `links` (name, target) and `files` (name,
    /// content), in that order, into `<root>/unpacked`.
    fn extract_links(links: &[(&str, &str)], files: &[(&str, &[u8])]) -> (PathBuf, PathBuf) {
        use std::io::Write;
        let root = std::env::temp_dir().join(format!("isideload-link-{}", uuid::Uuid::new_v4()));
        let unpacked = root.join("unpacked");
        std::fs::create_dir_all(&unpacked).unwrap();
        let ipa = root.join("Link.ipa");
        let mut zip = zip::ZipWriter::new(File::create(&ipa).unwrap());
        let options = zip::write::SimpleFileOptions::default();
        for (name, target) in links {
            zip.add_symlink(*name, *target, options).unwrap();
        }
        for (name, content) in files {
            zip.start_file(*name, options).unwrap();
            zip.write_all(content).unwrap();
        }
        zip.finish().unwrap();
        let mut archive = zip::ZipArchive::new(File::open(&ipa).unwrap()).unwrap();
        extract_archive(&mut archive, &unpacked).unwrap();
        (root, unpacked)
    }

    fn is_link(path: &Path) -> bool {
        std::fs::symlink_metadata(path).is_ok_and(|meta| meta.is_symlink())
    }

    /// A link to an absolute path is left out, whether the path is outside the
    /// extraction folder or not, as is one with no target, and the rest of the
    /// app is extracted.
    #[test]
    fn leaves_out_a_link_with_an_absolute_target() {
        let root = std::env::temp_dir().join(format!("isideload-target-{}", uuid::Uuid::new_v4()));
        std::fs::create_dir_all(&root).unwrap();
        let secret = root.join("pairing.plist");
        std::fs::write(&secret, b"secret").unwrap();
        let secret_path = secret.to_string_lossy().into_owned();
        let info = info_plist("com.example.t");
        let (unpack_root, unpacked) = extract_links(
            &[
                ("Payload/T.app/embedded.mobileprovision", secret_path.as_str()),
                ("Payload/T.app/a.dat", "/etc/hosts"),
                ("Payload/T.app/empty", ""),
            ],
            &[("Payload/T.app/Info.plist", &info)],
        );
        let app = unpacked.join("Payload/T.app");
        assert!(std::fs::symlink_metadata(app.join("embedded.mobileprovision")).is_err());
        assert!(std::fs::symlink_metadata(app.join("a.dat")).is_err());
        assert!(std::fs::symlink_metadata(app.join("empty")).is_err());
        assert!(app.join("Info.plist").is_file());

        // What signing does next lands in the app.
        std::fs::write(app.join("embedded.mobileprovision"), b"profile").unwrap();
        assert_eq!(std::fs::read(&secret).unwrap(), b"secret");
        let _ = std::fs::remove_dir_all(&root);
        let _ = std::fs::remove_dir_all(&unpack_root);
    }

    /// A relative link is left out when it climbs out of the extraction folder:
    /// by more `..` than the folder it's in is deep, by fewer when it's reached
    /// through a link to a folder nearer the root, or by a `..` after a name.
    #[test]
    fn leaves_out_a_relative_link_that_escapes() {
        let (root, unpacked) = extract_links(
            &[
                // `<root>` stands in for SideInstaller's container: three `..`
                // from `Payload/T.app` reach it.
                ("Payload/T.app/embedded.mobileprovision", "../../../pairing.plist"),
                ("Payload/T.app/Frameworks/up", "../.."),
                ("Payload/T.app/Frameworks/up/through", "../../pairing.plist"),
                ("Payload/T.app/back", "Frameworks/../../../../pairing.plist"),
                ("Payload/T.app/Frameworks/turn", "up/../../pairing.plist"),
            ],
            &[("Payload/T.app/Frameworks/keep", b"kept")],
        );
        let secret = root.join("pairing.plist");
        std::fs::write(&secret, b"secret").unwrap();
        let app = unpacked.join("Payload/T.app");
        // Stays inside, so it's kept: it leads to `Payload`.
        assert!(is_link(&app.join("Frameworks/up")));
        for left_out in [
            app.join("embedded.mobileprovision"),
            unpacked.join("Payload/through"),
            app.join("back"),
            app.join("Frameworks/turn"),
        ] {
            assert!(std::fs::symlink_metadata(&left_out).is_err(), "{left_out:?}");
        }

        std::fs::write(app.join("embedded.mobileprovision"), b"profile").unwrap();
        assert_eq!(std::fs::read(&secret).unwrap(), b"secret");
        let _ = std::fs::remove_dir_all(&root);
    }

    /// The links a bundle carries, relative and inside it, come out as they
    /// were: a versioned framework's, and one that goes up to a shared folder.
    #[test]
    fn keeps_relative_links_that_stay_inside() {
        let framework = "Payload/T.app/Frameworks/X.framework";
        let links = [
            (format!("{framework}/Versions/Current"), "A"),
            (format!("{framework}/X"), "Versions/Current/X"),
            (format!("{framework}/Resources"), "./Versions/Current/Resources/"),
            ("Payload/T.app/PlugIns/W.appex/Shared".to_string(), "../../Shared"),
            ("Payload/T.app/top".to_string(), "../.."),
        ];
        let links: Vec<(&str, &str)> = links.iter().map(|(name, target)| (name.as_str(), *target)).collect();
        let binary = format!("{framework}/Versions/A/X");
        let resource = format!("{framework}/Versions/A/Resources/Info.plist");
        let (root, unpacked) = extract_links(
            &links,
            &[
                (&binary, b"binary"),
                (&resource, b"info"),
                ("Payload/T.app/Shared/data", b"shared"),
            ],
        );
        for (name, target) in &links {
            assert_eq!(std::fs::read_link(unpacked.join(name)).unwrap(), Path::new(target), "{name}");
        }
        let framework = unpacked.join(framework);
        assert_eq!(std::fs::read(framework.join("X")).unwrap(), b"binary");
        assert_eq!(std::fs::read(framework.join("Resources/Info.plist")).unwrap(), b"info");
        assert_eq!(
            std::fs::read(unpacked.join("Payload/T.app/PlugIns/W.appex/Shared/data")).unwrap(),
            b"shared"
        );
        assert_eq!(
            unpacked.join("Payload/T.app/top").canonicalize().unwrap(),
            unpacked.canonicalize().unwrap()
        );
        let _ = std::fs::remove_dir_all(&root);
    }

    /// SideInstaller issue #110: the ExtensionKit extension in Extensions kept
    /// its bundle ID, which iOS refused as not under the app's new one.
    #[test]
    fn rebases_extensions_in_plugins_and_extensions() {
        use crate::sideload::bundle::tests::{TempDir, write_app_with_both_extension_kinds};

        let dir = TempDir::new();
        let app_dir = write_app_with_both_extension_kinds(&dir.0);
        let mut app = Application::new(app_dir.clone()).unwrap();
        app.update_bundle_id("com.zarz.mornye", "com.zarz.mornye.TEAMID1234")
            .unwrap();

        // As `sign_app` does before signing.
        app.bundle.write_info().unwrap();
        for ext in app.bundle.app_extensions_mut() {
            ext.write_info().unwrap();
        }

        let id_on_disk = |bundle: &str| -> String {
            let info: plist::Dictionary =
                plist::from_file(app_dir.join(bundle).join("Info.plist")).unwrap();
            info["CFBundleIdentifier"].as_string().unwrap().to_string()
        };
        assert_eq!(id_on_disk(""), "com.zarz.mornye.TEAMID1234");
        assert_eq!(
            id_on_disk("PlugIns/PlayerWidget.appex"),
            "com.zarz.mornye.TEAMID1234.PlayerWidget"
        );
        assert_eq!(
            id_on_disk("Extensions/LinkNowPlaying.appex"),
            "com.zarz.mornye.TEAMID1234.LinkNowPlaying"
        );
        // Neither an extension nor under the app's ID: left alone, and no
        // reason to refuse the app.
        assert_eq!(id_on_disk("Extensions/Strings.bundle"), "org.example.Strings");
        assert_eq!(id_on_disk("Frameworks/Flutter.framework"), "io.flutter.flutter");
    }

    #[test]
    fn app_groups_reach_the_extensions() {
        for special in [SpecialApp::SideStore, SpecialApp::SideStoreLc, SpecialApp::AltStore] {
            let mut test = TestApp::new(&[("CFBundleIdentifier", "com.example.app")]);
            test.app.set_app_groups(Some(&special), &[GROUP.to_string()]);

            assert_eq!(test.main_value("ALTAppGroups"), Some(&groups()), "{special}");
            assert_eq!(test.widget_value("ALTAppGroups"), Some(&groups()), "{special}");
        }
    }

    #[test]
    fn other_apps_get_no_app_groups() {
        for special in [Some(SpecialApp::StikStore), Some(SpecialApp::LiveContainer), None] {
            let mut test = TestApp::new(&[("CFBundleIdentifier", "com.example.app")]);
            test.app.set_app_groups(special.as_ref(), &[GROUP.to_string()]);

            assert_eq!(test.main_value("ALTAppGroups"), None, "{special:?}");
            assert_eq!(test.widget_value("ALTAppGroups"), None, "{special:?}");
        }
    }

    /// An app that came with app groups of its own is told what they're called
    /// now, its own ahead of the one every app gets.
    #[test]
    fn an_app_with_groups_of_its_own_is_told_them() {
        let mut test = TestApp::new(&[("CFBundleIdentifier", "com.example.app")]);
        let all = [GROUP, "group.com.example.a.TEAMID", "group.com.example.b.TEAMID"];
        test.app.set_app_groups(None, &all.map(str::to_string));

        let listed = plist::Value::Array(vec![all[1].into(), all[2].into(), all[0].into()]);
        assert_eq!(test.main_value("ALTAppGroups"), Some(&listed));
        assert_eq!(test.widget_value("ALTAppGroups"), Some(&listed));
    }

    #[test]
    fn altstore_gets_the_device_udid() {
        let shipped = [
            ("CFBundleIdentifier", "com.rileytestut.AltStore"),
            ("ALTDeviceID", "SHIPPED-UDID"),
        ];

        let mut test = TestApp::new(&shipped);
        test.app.set_alt_info(&SpecialApp::AltStore, Some("DEVICE-UDID"));
        assert_eq!(test.main_value("ALTDeviceID"), Some(&"DEVICE-UDID".into()));
        assert_eq!(test.widget_value("ALTDeviceID"), None);

        let mut test = TestApp::new(&shipped);
        test.app.set_alt_info(&SpecialApp::AltStore, None);
        assert_eq!(test.main_value("ALTDeviceID"), Some(&"SHIPPED-UDID".into()));
    }

    /// What AltServer bundles, made by CryptoKit as AltServer does it:
    /// `AES.GCM.seal(PLAINTEXT, using: SymmetricKey(data:
    /// SHA256.hash(data: MACHINE_ID))).combined`.
    const CRYPTOKIT_SEALED: &str = "I+l2DEWiBhUUgPVab47KxXzrL6G84DJXVi6OBf2x7iTKd1g6YSfua/juAE4oYZE3k6AMrzhIf8ggnnLBuoHUsktEcXu06+pb6ZZi8DcnCYFGS448/Q==";
    const PLAINTEXT: &[u8] = b"<?xml version=\"1.0\"?><plist version=\"1.0\"><dict/></plist>";
    const MACHINE_ID: &str = "TESTMACHINEID";

    /// Opens a sealed pairing file as AltStore's `bundledPairingFile()` does.
    fn open_sealed(sealed: &[u8], machine_id: &str) -> Option<Vec<u8>> {
        let (nonce, ciphertext) = sealed.split_at_checked(12)?;
        let nonce: [u8; 12] = nonce.try_into().ok()?;
        let cipher = Aes256Gcm::new(&Sha256::digest(machine_id.as_bytes()));
        let mut plaintext = ciphertext.to_vec();
        cipher
            .decrypt_in_place(&Nonce::from(nonce), &[], &mut plaintext)
            .ok()?;
        Some(plaintext)
    }

    #[test]
    fn opens_what_altserver_seals() {
        use base64::Engine;
        let sealed = base64::engine::general_purpose::STANDARD
            .decode(CRYPTOKIT_SEALED)
            .unwrap();

        assert_eq!(open_sealed(&sealed, MACHINE_ID).as_deref(), Some(PLAINTEXT));
        assert_eq!(open_sealed(&sealed, "ANOTHERMACHINE"), None);
    }

    #[test]
    fn seals_as_altserver_does() {
        let sealed = seal_pairing_file(PLAINTEXT, MACHINE_ID).unwrap();

        assert_eq!(sealed.len(), 12 + PLAINTEXT.len() + 16);
        assert_eq!(open_sealed(&sealed, MACHINE_ID).as_deref(), Some(PLAINTEXT));
        assert_ne!(seal_pairing_file(PLAINTEXT, MACHINE_ID).unwrap(), sealed);
    }

    #[test]
    fn bundles_the_pairing_file_when_it_can() {
        let runtime = tokio::runtime::Runtime::new().unwrap();
        let bundled = |pairing_file: Option<&[u8]>, machine_id: &str| {
            let test = TestApp::new(&[("CFBundleIdentifier", "com.rileytestut.AltStore")]);
            runtime
                .block_on(test.app.bundle_pairing_file(pairing_file, machine_id))
                .unwrap();
            std::fs::read(test.app.bundle.bundle_dir.join(ALT_PAIRING_FILE)).ok()
        };

        let sealed = bundled(Some(PLAINTEXT), MACHINE_ID).unwrap();
        assert_eq!(open_sealed(&sealed, MACHINE_ID).as_deref(), Some(PLAINTEXT));
        assert_eq!(bundled(None, MACHINE_ID), None);
        assert_eq!(bundled(Some(PLAINTEXT), ""), None);
    }

    #[test]
    fn only_altstore_gets_the_device_udid() {
        let mut test = TestApp::new(&[("CFBundleIdentifier", "com.SideStore.SideStore")]);
        test.app.set_alt_info(&SpecialApp::SideStore, Some("UDID"));

        assert_eq!(test.main_value("ALTDeviceID"), None);
    }
}
