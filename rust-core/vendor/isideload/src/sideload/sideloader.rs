use crate::{
    dev::{
        app_groups::AppGroupsApi,
        app_ids::AppIdsApi,
        developer_session::DeveloperSession,
        device_type::DeveloperDeviceType,
        devices::DevicesApi,
        teams::{DeveloperTeam, TeamsApi},
    },
    sideload::{
        TeamSelection,
        application::{Application, SpecialApp},
        builder::MaxCertsBehavior,
        cert_identity::CertificateIdentity,
        sign,
        sign_as::{SignAs, SignedApp},
    },
    util::storage::SideloadingStorage,
};
#[cfg(feature = "install")]
use crate::util::device::IdeviceInfo;

use std::path::PathBuf;
use std::time::SystemTime;

use futures_util::future::{try_join, try_join3, try_join_all};
#[cfg(feature = "install")]
use idevice::provider::IdeviceProvider;
use rootcause::{option_ext::OptionExt, prelude::*};
use tracing::{info, warn};

/// Whether [`Sideloader::sign_app`] enables the Increased Memory Limit
/// capability on the app's App IDs before the profile is requested. The
/// profile then grants `com.apple.developer.kernel.increased-memory-limit`, and
/// the app is signed with it, which raises the memory iOS lets it use.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum MemoryLimit {
    /// Leave the App IDs as they are.
    Off,
    /// Enable it, and fail if Apple refuses: the app needs it (Madeira).
    Required,
    /// Enable it unless the app is an app store that refreshes itself (see
    /// `renews_own_app_id`); if Apple refuses, sign without it.
    Preferred,
}

impl MemoryLimit {
    /// The mode to use for an app that is `special`.
    fn for_app(self, special: Option<&SpecialApp>) -> MemoryLimit {
        match (self, special) {
            (MemoryLimit::Preferred, Some(app)) if renews_own_app_id(app) => MemoryLimit::Off,
            (limit, _) => limit,
        }
    }
}

/// Whether `app` is an app store that refreshes itself. Once Apple expires its
/// App ID (7 days after it was registered, on a free team), it registers a new
/// one and refreshes by installing that App ID's profiles, without signing
/// itself again. LiveContainer on its own is refreshed by whatever installed it.
///
/// SideStore doesn't enable Increased Memory Limit on the App ID it registers
/// for a free team: SideSign's `Feature.freeFeatures` is App Groups and
/// Inter-App Audio only (SideStore issue #1616; the fix, SideSign PR #4, was
/// still unmerged on 2026-10-28, and SideStore's `develop` pins SideSign
/// 752d1ef). A SideStore signed with the entitlement, or a LiveContainer it
/// lives in, would then get profiles that grant less than its signature claims.
/// AltStore enables it again (AltSign b2c8861), and StikStore wasn't checked;
/// none of them needs the memory, so all four are left alone.
fn renews_own_app_id(app: &SpecialApp) -> bool {
    !matches!(app, SpecialApp::LiveContainer)
}

pub struct Sideloader {
    team_selection: TeamSelection,
    storage: Box<dyn SideloadingStorage>,
    dev_session: DeveloperSession,
    machine_name: String,
    apple_email: String,
    max_certs_behavior: MaxCertsBehavior,
    //extensions_behavior: ExtensionsBehavior,
    // Only `install_app` reads it.
    #[cfg_attr(not(feature = "install"), allow(dead_code))]
    delete_app_after_install: bool,
    team: Option<DeveloperTeam>,
}

impl Sideloader {
    /// Construct a new `Sideloader` instance with the provided configuration
    ///
    /// See [`crate::sideload::SideloaderBuilder`] for more details and a more convenient way to construct a `Sideloader`.
    pub fn new(
        dev_session: DeveloperSession,
        apple_email: String,
        team_selection: TeamSelection,
        max_certs_behavior: MaxCertsBehavior,
        machine_name: String,
        storage: Box<dyn SideloadingStorage>,
        //extensions_behavior: ExtensionsBehavior,
        delete_app_after_install: bool,
    ) -> Self {
        Sideloader {
            team_selection,
            storage,
            dev_session,
            machine_name,
            apple_email,
            max_certs_behavior,
            //extensions_behavior,
            delete_app_after_install,
            team: None,
        }
    }

    /// Sign the app at the provided path and return the path to the signed app bundle (in a temp dir). To sign and install, see [`Self::install_app`].
    ///
    /// `memory_limit` says whether the App IDs get Increased Memory Limit
    /// first (see [`MemoryLimit`]).
    /// `register_device` is a device's (name, UDID) to register with the team
    /// first, since the provisioning profile only covers registered devices.
    /// `pairing_file` is that device's RPPairing record, which goes encrypted
    /// into AltStore's bundle and is ignored for every other app.
    /// `app_group` is false for an app that renews its own profile (Madeira):
    /// its App IDs then get no app group, so that a new App ID it registers
    /// later, which comes with none, yields a profile that still covers it.
    /// `extra_entitlements` are signed in on top of the profile's (see
    /// [`sign::merge_extra_entitlements`]); None signs with the profile's.
    /// `sign_as` is what differs from the usual (see [`SignAs`]).
    #[allow(clippy::too_many_arguments)]
    pub async fn sign_app(
        &mut self,
        app_path: PathBuf,
        team: Option<DeveloperTeam>,
        memory_limit: MemoryLimit,
        app_group: bool,
        register_device: Option<(&str, &str)>,
        pairing_file: Option<&[u8]>,
        extra_entitlements: Option<&plist::Dictionary>,
        sign_as: &SignAs,
    ) -> Result<SignedApp, Report> {
        let team = match team {
            Some(t) => t,
            None => self.get_team().await?,
        };

        // Requests that don't depend on each other go out together, each on its
        // own copy of the developer session. Anisette headers are fetched once
        // first, so every copy reuses them instead of asking the server again.
        self.dev_session
            .get_headers()
            .await
            .context("Failed to get anisette headers")?;
        let mut device_session = self.dev_session.clone();
        let mut cert_session = self.dev_session.clone();
        let mut app_id_session = self.dev_session.clone();
        let mut group_session = self.dev_session.clone();

        // What it's for: the iPhone or iPad when nothing's said.
        let platform = sign_as.tv.then_some(DeveloperDeviceType::Tvos);
        let registration = async {
            if let Some((name, udid)) = register_device
                && let Err(e) = device_session
                    .ensure_device_registered(&team, name, udid, platform)
                    .await
            {
                bail!("device registration failed for UDID {udid}: {e}");
            }
            // watchOS refuses an app whose profile doesn't list the Watch. The
            // iPhone's app installs all the same.
            for udid in &sign_as.watches {
                let watch = Some(DeveloperDeviceType::Watchos);
                if let Err(e) =
                    device_session.ensure_device_registered(&team, "Apple Watch", udid, watch).await
                {
                    warn!("An Apple Watch wasn't registered with the team: {e}");
                }
            }
            Ok::<(), Report>(())
        };

        let certificate = async {
            Ok::<_, Report>(
                CertificateIdentity::retrieve(
                    &self.machine_name,
                    &self.apple_email,
                    &mut cert_session,
                    &team,
                    self.storage.as_ref(),
                    &self.max_certs_behavior,
                )
                .await
                .context("Failed to retrieve certificate identity")?,
            )
        };

        // Extracting the archive is blocking work, so it runs off this task and
        // the requests above keep moving meanwhile.
        let keep_watch = !sign_as.watches.is_empty();
        let bundle = async {
            let mut app = tokio::task::spawn_blocking(move || Application::open(app_path, keep_watch))
                .await
                .map_err(|e| report!("Failed to open application archive: {e}"))??;
            let special = app.get_special_app();
            let wanted_memory_limit = memory_limit;
            let memory_limit = wanted_memory_limit.for_app(special.as_ref());
            if memory_limit != wanted_memory_limit
                && let Some(special) = &special
            {
                info!("Leaving Increased Memory Limit off: {special} renews its own App ID");
            }

            let main_bundle_id = app.main_bundle_id()?;
            let main_app_name = app.main_app_name()?;
            let usual_app_id = format!("{}.{}", main_bundle_id, team.team_id);
            let main_app_id_str = sign_as.app_id.clone().unwrap_or_else(|| usual_app_id.clone());
            if main_app_id_str != usual_app_id {
                info!("Signing {main_bundle_id} under the App ID {main_app_id_str}");
            }
            let group_identifiers = if app_group {
                app.app_groups(
                    &main_app_id_str,
                    &team.team_id,
                    special.as_ref(),
                    &sign_as.app_groups,
                )
            } else {
                Vec::new()
            };
            app.update_bundle_id(&main_bundle_id, &main_app_id_str)?;
            app.keep_identifiers(&sign_as.known_ids);
            app.drop_unmatched_watch_intents()?;

            let mut signers = app.signers(sign_as.extension_ids);
            let (mut app_ids, app_groups) = try_join(
                app.register_app_ids(&mut app_id_session, &team, &mut signers),
                async {
                    if group_identifiers.is_empty() {
                        return Ok(Vec::new());
                    }
                    group_session
                        .ensure_app_groups(&team, &main_app_name, &group_identifiers, None)
                        .await
                },
            )
            .await?;

            // Each App ID is configured on its own session, all at once.
            try_join_all(app_ids.iter_mut().zip(&signers).map(|(app_id, signer)| {
                let mut session = app_id_session.clone();
                let (team, app_groups) = (&team, &app_groups);
                async move {
                    if !app_groups.is_empty() {
                        app_id.ensure_group_feature(&mut session, team).await?;
                        session
                            .assign_app_groups(team, app_groups, app_id, None)
                            .await?;
                    }
                    if memory_limit != MemoryLimit::Off && !signer.on_watch {
                        match session.add_increased_memory_limit(team, app_id).await {
                            Ok(()) => {
                                info!("Increased Memory Limit enabled for {}", app_id.identifier)
                            }
                            Err(e) if memory_limit == MemoryLimit::Preferred => warn!(
                                "Couldn't enable Increased Memory Limit for {}, signing without it: {e}",
                                app_id.identifier
                            ),
                            Err(e) => return Err(e),
                        }
                    }
                    Ok::<(), Report>(())
                }
            }))
            .await?;

            info!("App IDs configured");
            let app_groups: Vec<String> = app_groups.into_iter().map(|g| g.identifier).collect();
            Ok::<_, Report>((app, special, app_groups, signers, app_ids))
        };

        let ((), cert_identity, (mut app, special, app_groups, signers, app_ids)) =
            try_join3(registration, certificate, bundle).await?;

        // The profiles have to come after the device and App IDs are set up; the
        // certificate goes into the bundle meanwhile.
        let dev_session = &self.dev_session;
        let ((), profiles) = try_join(
            async {
                app.apply_special_app_behavior(
                    &special,
                    &app_groups,
                    &cert_identity,
                    register_device.map(|(_, udid)| udid),
                    pairing_file,
                )
                .await
                .context("Failed to modify app bundle")?;
                Ok::<(), Report>(())
            },
            try_join_all(signers.into_iter().zip(&app_ids).map(|(signer, app_id)| {
                let mut session = dev_session.clone();
                let team = &team;
                let platform =
                    if signer.on_watch { Some(DeveloperDeviceType::Watchos) } else { platform };
                async move {
                    let profile = session
                        .download_team_provisioning_profile(team, app_id, platform)
                        .await?;
                    info!("Acquired the provisioning profile of {}", signer.identifier);
                    Ok::<_, Report>((signer, profile))
                }
            })),
        )
        .await?;

        app.bundle.write_info()?;
        for part in app.bundle.parts() {
            part.write_info()?;
        }
        for framework in app.bundle.frameworks() {
            framework.write_info()?;
        }

        // `sign` writes embedded.mobileprovision into the app and each .appex
        // as it signs them, since the profile is sealed into CodeResources.
        // Hosts read an extension's copy back: AltStore-family apps reject an
        // extension without one.
        let sharing = sign::sign(
            &mut app,
            &cert_identity,
            &profiles,
            &app_groups,
            &special,
            &team,
            extra_entitlements,
        )
        .context("Failed to sign app")?;

        info!("App signed!");

        Ok(SignedApp {
            special,
            bundle_id: app.main_bundle_id()?,
            own_ids: profiles
                .iter()
                .skip(1)
                .map(|(signer, _)| (signer.folder.clone(), signer.identifier.clone()))
                .collect(),
            sharing,
            app_groups,
            expires: profiles.iter().map(|(_, profile)| SystemTime::from(profile.date_expire)).min(),
            bundle_dir: app.into_bundle_dir(),
        })
    }

    #[cfg(feature = "install")]
    /// Sign and install an app to a device. `memory_limit` and `pairing_file`
    /// are as for [`Self::sign_app`].
    pub async fn install_app(
        &mut self,
        device_provider: &impl IdeviceProvider,
        app_path: PathBuf,
        memory_limit: MemoryLimit,
        pairing_file: Option<&[u8]>,
    ) -> Result<Option<SpecialApp>, Report> {
        let device_info = IdeviceInfo::from_device(device_provider).await?;

        let team = self.get_team().await?;
        let signed = self
            .sign_app(
                app_path,
                Some(team),
                memory_limit,
                true,
                Some((&device_info.name, &device_info.udid)),
                pairing_file,
                None,
                &SignAs::default(),
            )
            .await?;
        let signed_app_path = signed.bundle_dir;

        info!("Transferring App...");

        crate::sideload::install::install_app(device_provider, &signed_app_path, |progress| {
            info!("Installing: {}%", progress);
        })
        .await
        .context("Failed to install app on device")?;

        if self.delete_app_after_install
            && let Err(e) = tokio::fs::remove_dir_all(signed_app_path).await
        {
            tracing::warn!("Failed to remove temporary signed app file: {}", e);
        }

        Ok(signed.special)
    }

    /// Get the developer team according to the configured team selection behavior
    pub async fn get_team(&mut self) -> Result<DeveloperTeam, Report> {
        if let Some(team) = &self.team {
            return Ok(team.clone());
        }
        let teams = self.dev_session.list_teams().await?;
        let team = match teams.len() {
            0 => {
                bail!("No developer teams available")
            }
            1 => teams.into_iter().next().ok_or_report()?,
            _ => {
                info!(
                    "Multiple developer teams found, {} as per configuration",
                    self.team_selection
                );
                match &self.team_selection {
                    TeamSelection::First => teams.into_iter().next().ok_or_report()?,
                    TeamSelection::PromptOnce(prompt_fn)
                    | TeamSelection::PromptAlways(prompt_fn) => {
                        let selection =
                            prompt_fn(&teams).ok_or_else(|| report!("No team selected"))?;
                        teams
                            .into_iter()
                            .find(|t| t.team_id == selection)
                            .ok_or_else(|| report!("No team found with ID {}", selection))?
                    }
                }
            }
        };
        if !matches!(&self.team_selection, TeamSelection::PromptAlways(_)) {
            self.team = Some(team.clone());
        }
        Ok(team)
    }

    /// Use `team` without asking Apple, for a caller that has already listed the
    /// teams and picked one as the team selection would.
    pub fn set_team(&mut self, team: DeveloperTeam) {
        self.team = Some(team);
    }

    pub fn get_dev_session(&mut self) -> &mut DeveloperSession {
        &mut self.dev_session
    }

    pub fn get_email(&self) -> &str {
        &self.apple_email
    }
}

#[cfg(test)]
mod tests {
    use super::{MemoryLimit, SpecialApp};

    #[test]
    fn memory_limit_leaves_out_the_app_stores_that_refresh_themselves() {
        use MemoryLimit::{Off, Preferred, Required};
        let stores = [
            SpecialApp::SideStore,
            SpecialApp::SideStoreLc,
            SpecialApp::AltStore,
            SpecialApp::StikStore,
        ];
        for store in &stores {
            assert_eq!(Preferred.for_app(Some(store)), Off, "{store}");
            // An app that needs it gets it, whatever it is.
            assert_eq!(Required.for_app(Some(store)), Required, "{store}");
            assert_eq!(Off.for_app(Some(store)), Off, "{store}");
        }
        assert_eq!(Preferred.for_app(Some(&SpecialApp::LiveContainer)), Preferred);
        for limit in [Off, Required, Preferred] {
            assert_eq!(limit.for_app(None), limit);
        }
    }
}
