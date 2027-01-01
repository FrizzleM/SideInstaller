//! What an app is signed as, where that isn't the usual: under another app's
//! App ID, with an App ID for each extension, in the app groups it came with,
//! with its Apple Watch app, or for an Apple TV.
//!
//! The usual is one App ID per app, `<its bundle ID>.<team>`, whose profile its
//! extensions share, in one app group, for an iPhone.

use std::collections::BTreeMap;
use std::path::PathBuf;
use std::time::SystemTime;

use plist::{Dictionary, Value};
use rootcause::prelude::*;
use serde::Deserialize;
use tracing::info;

use crate::sideload::application::{Application, SpecialApp};
use crate::sideload::bundle::{Bundle, suffix_under};
use crate::sideload::signed_entitlements::signed_entitlements;

/// What the caller chose for one signing. The default is the usual.
#[derive(Debug, Clone, Default, Deserialize)]
#[serde(default)]
pub struct SignAs {
    /// The App ID the app takes in place of `<its bundle ID>.<team>`: one the
    /// team has, of an app that's no longer on the device. A free Apple ID gets
    /// ten a week, and can't take one back.
    pub app_id: Option<String>,
    /// An App ID and a profile for each app extension, which are signed with
    /// the app's otherwise.
    pub extension_ids: bool,
    /// The identifiers its extensions and Watch apps have where it's installed
    /// already, by their folders in the app: signed again, they keep them.
    pub known_ids: BTreeMap<String, String>,
    /// The app groups it gets in place of its own: a copy of LiveContainer
    /// shares the apps of the first one through that one's.
    pub app_groups: Vec<String>,
    /// The UDIDs of the Apple Watches its Watch app is for. It's left out when
    /// there are none.
    pub watches: Vec<String>,
    /// For an Apple TV, which only takes a profile of tvOS's.
    pub tv: bool,
}

/// A signed app, and what it was signed as.
#[derive(Debug)]
pub struct SignedApp {
    /// The `.app`, the caller's to delete.
    pub bundle_dir: PathBuf,
    pub special: Option<SpecialApp>,
    pub bundle_id: String,
    /// The identifiers of its extensions and Watch apps that have an App ID of
    /// their own, by their folders in the app.
    pub own_ids: BTreeMap<String, String>,
    /// How many extensions were signed with the app's profile.
    pub sharing: usize,
    pub app_groups: Vec<String>,
    /// When the first of its profiles runs out.
    pub expires: Option<SystemTime>,
}

/// A bundle signed with an App ID and a profile of its own.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Signer {
    /// Where it is in the app, such as "PlugIns/Widget.appex"; empty for the
    /// app itself.
    pub folder: String,
    pub identifier: String,
    /// What its App ID is called.
    pub name: String,
    /// It runs on the Apple Watch, with a profile of watchOS's.
    pub on_watch: bool,
}

impl Signer {
    fn holds(&self, other: &Signer) -> bool {
        self.folder.is_empty() || other.folder.starts_with(&format!("{}/", self.folder))
    }
}

/// Makes `signers`, the app first, need no more than `available` App IDs the
/// team doesn't have among `listed`: while they need more, an extension or
/// Watch app takes a listed one that none of them uses, under the identifier of
/// the app it's in, as iOS and watchOS ask. True when one did.
pub fn fit_app_ids(signers: &mut [Signer], listed: &[&str], available: usize) -> bool {
    let is_missing = |s: &Signer| !listed.contains(&s.identifier.as_str());
    let mut changed = false;
    for index in 1..signers.len() {
        if signers.iter().filter(|s| is_missing(s)).count() <= available {
            break;
        }
        if !is_missing(&signers[index]) {
            continue;
        }
        let Some(around) = signers[..index].iter().rposition(|s| s.holds(&signers[index])) else {
            continue;
        };
        let prefix = format!("{}.", signers[around].identifier);
        let Some(unused) = listed.iter().find(|id| {
            id.starts_with(&prefix) && !signers.iter().any(|s| s.identifier == **id)
        }) else {
            continue;
        };
        let before = std::mem::replace(&mut signers[index].identifier, unused.to_string());
        info!("{} takes the App ID {unused}, which nothing uses", signers[index].name);
        let taker = signers[index].clone();
        for inside in signers[index + 1..].iter_mut().filter(|s| taker.holds(s)) {
            if let Some(rest) = suffix_under(&inside.identifier, &before) {
                inside.identifier = format!("{}{rest}", taker.identifier);
            }
        }
        changed = true;
    }
    changed
}

/// `identifier` moved from under `old` to under `new`; one that wasn't under
/// `old` keeps only its last part.
fn moved(identifier: &str, old: &str, new: &str) -> String {
    match suffix_under(identifier, old) {
        Some(rest) if !rest.is_empty() => format!("{new}{rest}"),
        _ => format!("{new}.{}", identifier.rsplit('.').next().unwrap_or("watchkitapp")),
    }
}

/// `group`, an app group of another team's, as `team_id` has it: with the team
/// after it, as AltStore and SideStore write them.
fn team_group(group: &str, team_id: &str) -> String {
    if group.ends_with(&format!(".{team_id}")) {
        group.to_string()
    } else {
        format!("{group}.{team_id}")
    }
}

const APP_GROUPS: &str = "com.apple.security.application-groups";

fn dictionary<'a>(holder: &'a Dictionary, key: &str) -> Option<&'a Dictionary> {
    holder.get(key).and_then(Value::as_dictionary)
}

fn strings(value: Option<&Value>) -> Option<Vec<String>> {
    Some(value?.as_array()?.iter().filter_map(Value::as_string).map(str::to_string).collect())
}

impl Application {
    /// Where `bundle` is in the app, with "/" between its folders.
    fn folder_of(&self, bundle: &Bundle) -> String {
        folder_in(&self.bundle, bundle)
    }

    /// The bundles that get an App ID and a profile of their own: the app
    /// first, then each app extension when `extensions` is set, then its Watch
    /// apps and their extensions, which can't use the iPhone app's.
    pub fn signers(&self, extensions: bool) -> Vec<Signer> {
        let signer = |bundle: &Bundle| Signer {
            folder: self.folder_of(bundle),
            identifier: bundle.bundle_identifier().unwrap_or("").to_string(),
            name: bundle.bundle_name().unwrap_or("").to_string(),
            on_watch: self.folder_of(bundle).starts_with("Watch/"),
        };
        std::iter::once(&self.bundle)
            .chain(self.bundle.parts())
            .map(signer)
            .filter(|s| s.folder.is_empty() || s.on_watch || extensions)
            .collect()
    }

    /// Gives its Watch apps, and their extensions, identifiers under the app's
    /// new one. A Watch app names the iPhone app it belongs to, and its
    /// extension the Watch app: iOS refuses an app whose Watch app names
    /// another.
    pub(crate) fn name_watch_apps(&mut self, old: &str, new: &str) {
        let mut around = String::new();
        let root = self.bundle.clone();
        self.bundle.change_parts(|part| {
            let folder = folder_in(&root, part);
            let Some(identifier) = part.bundle_identifier().map(str::to_string) else { return };
            if !folder.starts_with("Watch/") {
                return;
            }
            let is_app = folder.matches('/').count() == 1;
            let mut named = moved(&identifier, old, new);
            if !is_app && suffix_under(&named, &around).is_none_or(str::is_empty) {
                named = moved(&identifier, "", &around);
            }
            part.set_bundle_identifier(&named);
            if is_app {
                around = named;
            }
        });
        self.follow_identifiers();
    }

    /// Has each Watch app and Watch extension name the app around it by the
    /// identifier that one has now.
    fn follow_identifiers(&mut self) {
        let main = self.bundle.bundle_identifier().unwrap_or("").to_string();
        let root = self.bundle.clone();
        let mut around = String::new();
        self.bundle.change_parts(|part| {
            let folder = folder_in(&root, part);
            if !folder.starts_with("Watch/") {
                return;
            }
            if folder.matches('/').count() == 1 {
                around = part.bundle_identifier().unwrap_or("").to_string();
            }
            if let Some(companion) = part.app_info.get_mut("WKCompanionAppBundleIdentifier") {
                *companion = Value::String(main.clone());
            }
            if let Some(watch) = part
                .app_info
                .get_mut("NSExtension")
                .and_then(Value::as_dictionary_mut)
                .and_then(|extension| extension.get_mut("NSExtensionAttributes"))
                .and_then(Value::as_dictionary_mut)
                .and_then(|attributes| attributes.get_mut("WKAppBundleIdentifier"))
            {
                *watch = Value::String(around.clone());
            }
        });
    }

    /// Gives the extensions and Watch apps the identifiers in `known`, by their
    /// folders: those they had when the app was signed before. One that isn't
    /// under the app's any more, or that two would share, is left.
    pub fn keep_identifiers(&mut self, known: &BTreeMap<String, String>) {
        if known.is_empty() {
            return;
        }
        let mut signers = self.signers(true);
        for index in 1..signers.len() {
            let Some(identifier) = known.get(&signers[index].folder) else { continue };
            let around = signers[..index].iter().rfind(|s| s.holds(&signers[index]));
            let fits = around.is_some_and(|around| {
                suffix_under(identifier, &around.identifier).is_some_and(|rest| !rest.is_empty())
            });
            if fits && !signers.iter().any(|s| s.identifier == *identifier) {
                signers[index].identifier = identifier.clone();
            }
        }
        self.take_identifiers(&signers);
    }

    /// Gives each of `signers` that's in the app the identifier it has there.
    pub(crate) fn take_identifiers(&mut self, signers: &[Signer]) {
        let root = self.bundle.clone();
        self.bundle.change_parts(|part| {
            let folder = folder_in(&root, part);
            if let Some(signer) = signers.iter().find(|s| s.folder == folder)
                && part.bundle_identifier() != Some(signer.identifier.as_str())
            {
                part.set_bundle_identifier(&signer.identifier);
            }
        });
        self.follow_identifiers();
    }

    /// The app groups the app came signed with, else those of the first
    /// extension that has some, in their order: nothing else in an IPA names
    /// them.
    fn signed_app_groups(&self) -> Vec<String> {
        std::iter::once(&self.bundle)
            .chain(self.bundle.app_extensions())
            .filter_map(|bundle| {
                let executable = bundle.app_info.get("CFBundleExecutable")?.as_string()?;
                let entitlements = signed_entitlements(&bundle.bundle_dir.join(executable))?;
                let mut groups = strings(entitlements.get(APP_GROUPS))?;
                groups.retain(|group| group.len() > "group.".len() && group.starts_with("group."));
                (!groups.is_empty()).then_some(groups)
            })
            .next()
            .unwrap_or_default()
    }

    /// The app groups the app gets as `main_app_id`, in the order it looks
    /// through them: the one it has always had here, then every one it came
    /// signed with, for this team. An app that has several finds no folder for
    /// the ones it isn't given. `chosen`, when there are any, stand in for
    /// them.
    ///
    /// LiveContainer keeps what its apps share, and the certificate it was
    /// given, in SideStore's or AltStore's group when it has one and else in
    /// the first it has, so it only gets its own: with SideStore's as well,
    /// which it comes signed with, it would look for all that in the wrong
    /// place. One of its copies, exported from it, comes signed with the groups
    /// the two have in common, which are the ones it needs.
    pub fn app_groups(
        &self,
        main_app_id: &str,
        team_id: &str,
        special: Option<&SpecialApp>,
        chosen: &[String],
    ) -> Vec<String> {
        if !chosen.is_empty() {
            return chosen.to_vec();
        }
        let own = match special {
            Some(SpecialApp::SideStoreLc) => format!("group.com.SideStore.SideStore.{team_id}"),
            _ => format!("group.{main_app_id}"),
        };
        let is_copy = self.livecontainer().is_some_and(|number| number > 1);
        let mut groups = match special {
            Some(SpecialApp::LiveContainer) if is_copy => Vec::new(),
            // These two register their App ID again themselves, with one group.
            Some(SpecialApp::SideStore | SpecialApp::AltStore | SpecialApp::LiveContainer) => {
                return vec![own];
            }
            _ => vec![own.clone()],
        };
        for group in self.signed_app_groups() {
            let group = team_group(&group, team_id);
            if !groups.contains(&group) {
                groups.push(group);
            }
        }
        if groups.is_empty() { vec![own] } else { groups }
    }

    /// Takes out of a Watch app the Siri intents its app doesn't have too,
    /// which the maker of the IPA may have removed from the app alone: iOS
    /// refuses the install otherwise (IntentsAppexIntentsSupportedNotASubset).
    pub fn drop_unmatched_watch_intents(&mut self) -> Result<(), Report> {
        let app = siri_intents(&self.bundle);
        let unmatched = |watch: &Bundle| match (siri_intents(watch), &app) {
            (None, _) => false,
            (Some(wanted), Some(app)) => !wanted.iter().all(|intent| app.contains(intent)),
            (Some(_), None) => true,
        };
        self.bundle.remove_watch_extensions(|watch, extension| {
            unmatched(watch) && is_siri_extension(extension)
        })?;
        self.bundle.change_parts(|part| {
            if is_watch_app(part) && unmatched(part) && part.app_info.remove("INIntentsSupported").is_some() {
                info!("Left Siri intents the app doesn't have out of its Apple Watch app");
            }
        });
        Ok(())
    }
}

fn folder_in(app: &Bundle, bundle: &Bundle) -> String {
    bundle
        .bundle_dir
        .strip_prefix(&app.bundle_dir)
        .map(|inside| {
            let names: Vec<_> = inside.components().map(|c| c.as_os_str().to_string_lossy()).collect();
            names.join("/")
        })
        .unwrap_or_default()
}

fn is_watch_app(bundle: &Bundle) -> bool {
    bundle.bundle_dir.extension().is_some_and(|extension| extension == "app")
}

fn is_siri_extension(extension: &Bundle) -> bool {
    dictionary(&extension.app_info, "NSExtension")
        .and_then(|e| e.get("NSExtensionPointIdentifier"))
        .and_then(Value::as_string)
        == Some("com.apple.intents-service")
}

/// The Siri intents of an app as iOS counts them, its own and its Siri
/// extensions'; None for one that has neither.
fn siri_intents(app: &Bundle) -> Option<Vec<String>> {
    let own = strings(app.app_info.get("INIntentsSupported"));
    let extensions: Vec<_> = app.app_extensions().iter().filter(|e| is_siri_extension(e)).collect();
    if own.is_none() && extensions.is_empty() {
        return None;
    }
    let mut intents = own.unwrap_or_default();
    for extension in extensions {
        let listed = dictionary(&extension.app_info, "NSExtension")
            .and_then(|e| dictionary(e, "NSExtensionAttributes"))
            .and_then(|attributes| strings(attributes.get("IntentsSupported")));
        intents.extend(listed.unwrap_or_default());
    }
    Some(intents)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::sideload::bundle::tests::{TempDir, write_bundle};
    use crate::sideload::signed_entitlements::tests::{signed_program, with_groups};
    use std::path::Path;

    const TEAM: &str = "TEAMID1234";

    /// Writes a bundle whose Info.plist also has `more`, and a program signed
    /// with `groups` when there are some.
    fn write(dir: &Path, identifier: &str, more: Dictionary, groups: &[&str]) {
        write_bundle(dir, identifier);
        let mut info: Dictionary = plist::from_file(dir.join("Info.plist")).unwrap();
        info.extend(more);
        info.insert("CFBundleExecutable".into(), "Program".into());
        info.insert("CFBundleName".into(), dir.file_stem().unwrap().to_string_lossy().to_string().into());
        plist::to_file_xml(dir.join("Info.plist"), &info).unwrap();
        if !groups.is_empty() {
            std::fs::write(dir.join("Program"), signed_program(&with_groups(groups))).unwrap();
        }
    }

    fn dict(entries: &[(&str, Value)]) -> Dictionary {
        entries.iter().map(|(k, v)| (k.to_string(), v.clone())).collect()
    }

    fn list(items: &[&str]) -> Value {
        Value::Array(items.iter().map(|i| Value::from(*i)).collect())
    }

    /// An app with a widget, a share extension, and a Watch app with an
    /// extension of its own.
    fn app(dir: &TempDir) -> Application {
        let root = dir.0.join("Example.app");
        write(&root, "com.example.app", Dictionary::new(), &[]);
        write(&root.join("PlugIns/Share.appex"), "com.example.app.share", Dictionary::new(), &[]);
        write(&root.join("PlugIns/Widget.appex"), "com.example.app.widget", Dictionary::new(), &[]);
        let watch = root.join("Watch/Watch.app");
        write(
            &watch,
            "com.example.app.watchkitapp",
            dict(&[("WKCompanionAppBundleIdentifier", "com.example.app".into())]),
            &[],
        );
        let attributes = dict(&[("WKAppBundleIdentifier", "com.example.app.watchkitapp".into())]);
        let extension = dict(&[("NSExtensionAttributes", Value::Dictionary(attributes))]);
        write(
            &watch.join("PlugIns/Watch Extension.appex"),
            "com.example.app.watchkitapp.ext",
            dict(&[("NSExtension", Value::Dictionary(extension))]),
            &[],
        );
        Application::new(root).unwrap()
    }

    fn identifiers(app: &Application) -> Vec<(String, String)> {
        let mut out: Vec<_> = app.signers(true).into_iter().map(|s| (s.folder, s.identifier)).collect();
        out[1..].sort();
        out
    }

    fn pairs(list: &[(&str, &str)]) -> Vec<(String, String)> {
        list.iter().map(|(a, b)| (a.to_string(), b.to_string())).collect()
    }

    #[test]
    fn everything_in_the_app_follows_its_identifier() {
        let dir = TempDir::new();
        let mut app = app(&dir);
        app.update_bundle_id("com.example.app", "com.gone.other.TEAMID1234").unwrap();

        assert_eq!(
            identifiers(&app),
            pairs(&[
                ("", "com.gone.other.TEAMID1234"),
                ("PlugIns/Share.appex", "com.gone.other.TEAMID1234.share"),
                ("PlugIns/Widget.appex", "com.gone.other.TEAMID1234.widget"),
                ("Watch/Watch.app", "com.gone.other.TEAMID1234.watchkitapp"),
                ("Watch/Watch.app/PlugIns/Watch Extension.appex", "com.gone.other.TEAMID1234.watchkitapp.ext"),
            ])
        );
        let watch = &app.bundle.watch_apps()[0];
        assert_eq!(
            watch.app_info["WKCompanionAppBundleIdentifier"],
            Value::from("com.gone.other.TEAMID1234")
        );
        let attributes = dictionary(&watch.app_extensions()[0].app_info, "NSExtension")
            .and_then(|e| dictionary(e, "NSExtensionAttributes"))
            .unwrap();
        assert_eq!(
            attributes["WKAppBundleIdentifier"],
            Value::from("com.gone.other.TEAMID1234.watchkitapp")
        );
    }

    /// Watch identifiers that aren't under the app's end up there all the same.
    #[test]
    fn a_watch_app_named_otherwise_goes_under_the_app() {
        let dir = TempDir::new();
        let root = dir.0.join("Example.app");
        write(&root, "com.example.app", Dictionary::new(), &[]);
        write(&root.join("Watch/W.app"), "org.elsewhere.watch", Dictionary::new(), &[]);
        write(&root.join("Watch/W.app/PlugIns/E.appex"), "org.elsewhere.extension", Dictionary::new(), &[]);
        let mut app = Application::new(root).unwrap();
        app.update_bundle_id("com.example.app", "com.example.app.TEAMID1234").unwrap();

        assert_eq!(
            identifiers(&app),
            pairs(&[
                ("", "com.example.app.TEAMID1234"),
                ("Watch/W.app", "com.example.app.TEAMID1234.watch"),
                ("Watch/W.app/PlugIns/E.appex", "com.example.app.TEAMID1234.watch.extension"),
            ])
        );
    }

    #[test]
    fn only_the_app_and_its_watch_app_have_app_ids_unless_asked() {
        let dir = TempDir::new();
        let app = app(&dir);
        let folders = |extensions| {
            app.signers(extensions).into_iter().map(|s| (s.folder, s.on_watch)).collect::<Vec<_>>()
        };
        let watch = [
            ("Watch/Watch.app".to_string(), true),
            ("Watch/Watch.app/PlugIns/Watch Extension.appex".to_string(), true),
        ];
        let usual = folders(false);
        assert_eq!(usual[0], (String::new(), false));
        assert_eq!(usual[1..], watch);
        let all = folders(true);
        assert_eq!(all.len(), 5);
        assert_eq!(all[0], usual[0]);
        assert_eq!(all[3..], watch);
    }

    fn signer(folder: &str, identifier: &str) -> Signer {
        Signer {
            folder: folder.into(),
            identifier: identifier.into(),
            name: folder.into(),
            on_watch: folder.starts_with("Watch/"),
        }
    }

    #[test]
    fn extensions_take_unused_app_ids_only_when_there_are_too_few() {
        let signers = || {
            vec![
                signer("", "com.gone.T"),
                signer("PlugIns/A.appex", "com.gone.T.share"),
                signer("PlugIns/B.appex", "com.gone.T.widget"),
            ]
        };
        let listed = ["com.gone.T", "com.gone.T.widget", "com.gone.T.old", "com.other.T.old", "com.gone.Tx"];

        let mut enough = signers();
        assert!(!fit_app_ids(&mut enough, &listed, 1));
        assert_eq!(enough, signers());

        let mut few = signers();
        assert!(fit_app_ids(&mut few, &listed, 0));
        assert_eq!(few[1].identifier, "com.gone.T.old");
        assert_eq!(few[2].identifier, "com.gone.T.widget");

        // None is left for it: the caller counts them again.
        let mut none = signers();
        assert!(!fit_app_ids(&mut none, &["com.gone.T", "com.gone.T.widget"], 0));
        assert_eq!(none, signers());
    }

    /// What's in a Watch app has to be under the Watch app's identifier.
    #[test]
    fn a_watch_apps_extension_moves_with_it() {
        let mut signers = vec![
            signer("", "com.gone.T"),
            signer("Watch/W.app", "com.gone.T.watchkitapp"),
            signer("Watch/W.app/PlugIns/E.appex", "com.gone.T.watchkitapp.ext"),
        ];
        let listed = ["com.gone.T", "com.gone.T.widget", "com.gone.T.widget.ext", "com.gone.T.other"];
        assert!(fit_app_ids(&mut signers, &listed, 0));
        assert_eq!(signers[1].identifier, "com.gone.T.widget");
        assert_eq!(signers[2].identifier, "com.gone.T.widget.ext");
    }

    #[test]
    fn signed_again_its_parts_keep_their_identifiers() {
        let dir = TempDir::new();
        let mut app = app(&dir);
        app.update_bundle_id("com.example.app", "com.example.app.T").unwrap();
        app.keep_identifiers(&BTreeMap::from([
            ("PlugIns/Share.appex".to_string(), "com.example.app.T.taken".to_string()),
            // Another app's by now, and one that's in use here.
            ("PlugIns/Widget.appex".to_string(), "com.elsewhere.T.widget".to_string()),
            ("Watch/Watch.app".to_string(), "com.example.app.T.taken".to_string()),
        ]));
        let named = identifiers(&app);
        assert_eq!(named[1].1, "com.example.app.T.taken");
        assert_eq!(named[2].1, "com.example.app.T.widget");
        assert_eq!(named[3].1, "com.example.app.T.watchkitapp");
    }

    #[test]
    fn an_app_keeps_all_of_its_app_groups() {
        let dir = TempDir::new();
        let root = dir.0.join("Example.app");
        write(
            &root,
            "com.example.app",
            Dictionary::new(),
            &["group.com.example.app", "group.com.example.shared", "iCloud.com.example", "group.",
              "group.com.example.shared.TEAMID1234"],
        );
        let app = Application::new(root).unwrap();
        let id = "com.example.app.TEAMID1234";
        let all = ["group.com.example.app.TEAMID1234", "group.com.example.shared.TEAMID1234"];
        assert_eq!(app.app_groups(id, TEAM, None, &[]), all);
        // One signed under another app's App ID has its own group first.
        assert_eq!(
            app.app_groups("com.gone.TEAMID1234", TEAM, None, &[]),
            ["group.com.gone.TEAMID1234", all[0], all[1]]
        );
        for store in [SpecialApp::SideStore, SpecialApp::AltStore] {
            assert_eq!(app.app_groups(id, TEAM, Some(&store), &[]), [all[0]], "{store}");
        }
        assert_eq!(
            app.app_groups(id, TEAM, Some(&SpecialApp::SideStoreLc), &[]),
            ["group.com.SideStore.SideStore.TEAMID1234", all[0], all[1]]
        );
        let shared = ["group.shared".to_string(), "group.other".to_string()];
        assert_eq!(app.app_groups(id, TEAM, None, &shared), shared);
    }

    /// It comes signed with SideStore's and AltStore's groups, and would keep
    /// what its apps share in SideStore's instead of its own from then on.
    #[test]
    fn livecontainer_keeps_to_the_group_it_has() {
        let published = ["group.com.SideStore.SideStore", "group.com.rileytestut.AltStore"];
        let made = |identifier: &str, scheme: &str, groups: &[&str]| {
            let dir = TempDir::new();
            let root = dir.0.join("LiveContainer.app");
            let types = dict(&[("CFBundleURLSchemes", list(&[scheme]))]);
            let info = dict(&[("CFBundleURLTypes", Value::Array(vec![Value::Dictionary(types)]))]);
            write(&root, identifier, info, groups);
            let app = Application::new(root).unwrap();
            let special = app.get_special_app();
            let installed = format!("{identifier}.{TEAM}");
            (app.livecontainer(), app.app_groups(&installed, TEAM, special.as_ref(), &[]))
        };
        let own = |id: &str| vec![format!("group.{id}.{TEAM}")];
        assert_eq!(
            made("com.kdt.livecontainer", "livecontainer", &published),
            (Some(1), own("com.kdt.livecontainer"))
        );
        // Under another bundle ID, set on the Customize sheet.
        assert_eq!(made("com.example.lc", "livecontainer", &published), (Some(1), own("com.example.lc")));

        // A copy LiveContainer made of itself: the groups the two share.
        let shared = format!("group.com.kdt.livecontainer.{TEAM}");
        assert_eq!(
            made("com.kdt.LiveContainer2", "livecontainer2", &[&shared]),
            (Some(2), vec![shared.clone()])
        );
        assert_eq!(
            made("com.kdt.LiveContainer3", "livecontainer3", &published),
            (Some(3), published.iter().map(|g| format!("{g}.{TEAM}")).collect())
        );
        assert_eq!(
            made("com.kdt.LiveContainer2", "livecontainer2", &[]),
            (Some(2), own("com.kdt.LiveContainer2"))
        );
        assert_eq!(made("com.example.app", "example", &[]).0, None);
    }

    /// A program with no signature says nothing, so the first extension that
    /// names some does.
    #[test]
    fn an_extension_can_name_the_app_groups() {
        let dir = TempDir::new();
        let root = dir.0.join("Example.app");
        write(&root, "com.example.app", Dictionary::new(), &[]);
        std::fs::write(root.join("Program"), b"unsigned").unwrap();
        write(&root.join("PlugIns/W.appex"), "com.example.app.w", Dictionary::new(), &["group.com.example.data"]);
        let app = Application::new(root).unwrap();
        assert_eq!(app.signed_app_groups(), ["group.com.example.data"]);
    }

    #[test]
    fn a_watch_app_loses_the_siri_intents_its_app_lacks() {
        let intents = |list: Value| {
            let extension = dict(&[
                ("NSExtensionPointIdentifier", "com.apple.intents-service".into()),
                ("NSExtensionAttributes", Value::Dictionary(dict(&[("IntentsSupported", list)]))),
            ]);
            dict(&[("NSExtension", Value::Dictionary(extension))])
        };
        for (of_app, stays) in [
            (Some(list(&["StartIntent", "StopIntent"])), true),
            (Some(list(&["StopIntent"])), false),
            (None, false),
        ] {
            let dir = TempDir::new();
            let root = dir.0.join("Example.app");
            let info = of_app.map(|l| dict(&[("INIntentsSupported", l)])).unwrap_or_default();
            write(&root, "com.example.app", info, &[]);
            let watch = root.join("Watch/W.app");
            write(&watch, "com.example.app.w", dict(&[("INIntentsSupported", list(&["StartIntent"]))]), &[]);
            write(&watch.join("PlugIns/Siri.appex"), "com.example.app.w.siri", intents(list(&["StartIntent"])), &[]);
            write(&watch.join("PlugIns/Face.appex"), "com.example.app.w.face", Dictionary::new(), &[]);

            let mut app = Application::new(root).unwrap();
            app.drop_unmatched_watch_intents().unwrap();
            let watch_app = &app.bundle.watch_apps()[0];
            assert_eq!(watch_app.app_info.contains_key("INIntentsSupported"), stays);
            assert_eq!(watch_app.app_extensions().len(), if stays { 2 } else { 1 });
            assert_eq!(watch.join("PlugIns/Siri.appex").exists(), stays);
            assert!(watch.join("PlugIns/Face.appex").exists());
        }
    }
}
