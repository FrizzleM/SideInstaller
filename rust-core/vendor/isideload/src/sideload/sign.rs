use apple_codesign_quick::{
    BundleSigningSettings, ProvisioningProfile, RustCryptoCmsSigner, sign_bundle,
};
use plist::Dictionary;
use rootcause::prelude::*;
use tracing::info;

use crate::{
    dev::{app_ids::Profile, teams::DeveloperTeam},
    sideload::{
        application::{Application, SpecialApp},
        bundle::Bundle,
        cert_identity::CertificateIdentity,
    },
};

/// Signs the app and every bundle in it with apple-codesign-quick, which
/// hashes and signs nested bundles in parallel (upstream cc9fa9c, iLoader
/// 2.3.0), and embeds the provisioning profile while doing so.
///
/// Every app extension, nested ones too, gets the main app's entitlements and
/// a copy of its profile, as before the switch: the main profile is the one
/// that authorizes them (README change 1). apple-codesign-quick gives a nested
/// bundle only what is listed for its bundle ID, which by default is no profile
/// and no entitlements, so each extension is listed, ExtensionKit ones in
/// `Extensions` too (change 14). Frameworks and dylibs get neither, as Xcode
/// signs them.
///
/// `extra` are entitlements the user picked, signed in on top of the
/// profile's for the app and its extensions alike (change 18).
pub fn sign(
    app: &mut Application,
    cert_identity: &CertificateIdentity,
    provisioning_profile: &Profile,
    special: &Option<SpecialApp>,
    team: &DeveloperTeam,
    extra: Option<&Dictionary>,
) -> Result<(), Report> {
    let profile_der: &[u8] = provisioning_profile.encoded_profile.as_ref();
    let profile =
        ProvisioningProfile::parse(profile_der).context("Failed to parse provisioning profile")?;
    let certificate_chain = cert_identity
        .profile_to_certificate_chain(&profile)
        .context("Failed to build the signing certificate chain")?;
    let signer = RustCryptoCmsSigner::new(
        cert_identity.private_key.clone(),
        cert_identity.certificate.clone(),
        certificate_chain,
    );

    let mut entitlements = entitlements(&profile, special, team);
    if let Some(extra) = extra {
        let changed = merge_extra_entitlements(&mut entitlements, extra, &team.team_id);
        info!("Signing with {} entitlement(s) from the user's file: {}", changed.len(), changed.join(", "));
    }

    clear_old_signatures(app)?;

    let mut settings = BundleSigningSettings::new(&team.team_id, entitlements.clone(), Some(&signer));
    settings.embedded_mobileprovision = Some(profile_der);
    for bundle_id in app_extension_ids(&app.bundle) {
        settings
            .embedded_mobileprovisions_by_bundle_id
            .insert(bundle_id.clone(), profile_der);
        settings
            .entitlements_by_bundle_id
            .insert(bundle_id, entitlements.clone());
    }

    info!(
        "Signing {} and {} app extension(s)",
        app.bundle
            .bundle_dir
            .file_name()
            .unwrap_or(app.bundle.bundle_dir.as_os_str())
            .to_string_lossy(),
        settings.entitlements_by_bundle_id.len()
    );
    sign_bundle(&app.bundle.bundle_dir, &settings).context(format!(
        "Failed to sign bundle: {}",
        app.bundle.bundle_dir.display()
    ))?;

    Ok(())
}

/// The bundle ID of every app extension in `bundle`, nested ones too, whether
/// it is in `PlugIns` or in `Extensions`.
fn app_extension_ids(bundle: &Bundle) -> Vec<String> {
    bundle
        .collect_nested_bundles()
        .iter()
        .filter(|nested| nested.bundle_dir.extension().and_then(|e| e.to_str()) == Some("appex"))
        .filter_map(|nested| nested.bundle_identifier().map(str::to_string))
        .collect()
}

/// Deletes each bundle's `_CodeSignature` folder before it is signed again.
///
/// apple-codesign-quick replaces `CodeResources` but seals anything else it
/// finds in there, such as the `ResourceRules` some re-signed IPAs carry.
/// Nothing in `_CodeSignature` is ever a sealed resource, so verification then
/// fails with "a sealed resource is missing or invalid". The old signer
/// skipped the folder.
fn clear_old_signatures(app: &Application) -> Result<(), Report> {
    let nested = app.bundle.collect_nested_bundles();
    let bundle_dirs = std::iter::once(&app.bundle.bundle_dir).chain(nested.iter().map(|b| &b.bundle_dir));
    for bundle_dir in bundle_dirs {
        let signature_dir = bundle_dir.join("_CodeSignature");
        if signature_dir.is_dir() {
            std::fs::remove_dir_all(&signature_dir).context(format!(
                "Failed to remove the old signature in {}",
                bundle_dir.display()
            ))?;
        }
    }
    Ok(())
}

/// The profile's entitlements, plus the keychain groups LiveContainer needs.
fn entitlements(
    profile: &ProvisioningProfile,
    special: &Option<SpecialApp>,
    team: &DeveloperTeam,
) -> Dictionary {
    let mut entitlements = profile.entitlements().clone();

    if matches!(
        special,
        Some(SpecialApp::SideStoreLc) | Some(SpecialApp::LiveContainer)
    ) {
        let mut keychain_access = vec![plist::Value::String(format!(
            "{}.com.kdt.livecontainer.shared",
            team.team_id
        ))];

        for number in 1..128 {
            keychain_access.push(plist::Value::String(format!(
                "{}.com.kdt.livecontainer.shared.{}",
                team.team_id, number
            )));
        }

        entitlements.insert(
            "keychain-access-groups".to_string(),
            plist::Value::Array(keychain_access),
        );
    }

    entitlements
}

/// Keys the profile alone decides: an app signed with another App ID or team
/// than its profile names doesn't install.
const PROFILE_ONLY: [&str; 2] = ["application-identifier", "com.apple.developer.team-identifier"];

/// Writes `extra`'s keys over `base`, the profile's entitlements, except the
/// App ID and team (change 18). Team prefixes in its values become `team_id`:
/// Xcode's `$(AppIdentifierPrefix)` and `$(TeamIdentifierPrefix)`, and
/// another team's ID at the start of a value ("ABCDE12345.com.example"), as
/// in an entitlements file taken from someone else's app. Returns the keys it
/// wrote.
///
/// An entitlement the profile doesn't grant stops the app installing; that's
/// for the user to weigh, so nothing else is filtered.
pub fn merge_extra_entitlements(base: &mut Dictionary, extra: &Dictionary, team_id: &str) -> Vec<String> {
    let mut written = Vec::new();
    for (key, value) in extra {
        if PROFILE_ONLY.contains(&key.as_str()) {
            continue;
        }
        base.insert(key.clone(), retarget(value, team_id));
        written.push(key.clone());
    }
    written
}

/// `value` with each string's team prefix moved to `team_id`.
fn retarget(value: &plist::Value, team_id: &str) -> plist::Value {
    match value {
        plist::Value::String(s) => {
            let prefix = format!("{team_id}.");
            let s = s
                .replace("$(AppIdentifierPrefix)", &prefix)
                .replace("$(TeamIdentifierPrefix)", &prefix);
            let bytes = s.as_bytes();
            let foreign_team = bytes.len() > 11
                && bytes[10] == b'.'
                && bytes[..10].iter().all(|b| b.is_ascii_uppercase() || b.is_ascii_digit());
            plist::Value::String(if foreign_team { format!("{prefix}{}", &s[11..]) } else { s })
        }
        plist::Value::Array(items) => plist::Value::Array(items.iter().map(|v| retarget(v, team_id)).collect()),
        plist::Value::Dictionary(dict) => plist::Value::Dictionary(
            dict.iter().map(|(k, v)| (k.clone(), retarget(v, team_id))).collect(),
        ),
        other => other.clone(),
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::sideload::bundle::tests::{TempDir, write_app_with_both_extension_kinds};

    /// Both kinds of extension get the main profile and entitlements under
    /// their new bundle IDs (SideInstaller issue #110); the framework and the
    /// resource bundle in Extensions get neither.
    #[test]
    fn every_app_extension_is_provisioned() {
        let dir = TempDir::new();
        let app_dir = write_app_with_both_extension_kinds(&dir.0);
        let mut app = Application {
            bundle: Bundle::new(app_dir).unwrap(),
        };
        app.update_bundle_id("com.zarz.mornye", "com.zarz.mornye.TEAMID1234")
            .unwrap();

        let mut ids = app_extension_ids(&app.bundle);
        ids.sort();
        assert_eq!(
            ids,
            [
                "com.zarz.mornye.TEAMID1234.LinkNowPlaying",
                "com.zarz.mornye.TEAMID1234.PlayerWidget",
            ]
        );
    }

    /// The user's keys go over the profile's, but never its App ID or team,
    /// and team prefixes move to the signing team (change 18).
    #[test]
    fn extra_entitlements_merge_over_the_profile() {
        use plist::Value;
        let mut base = Dictionary::new();
        base.insert("application-identifier".into(), Value::String("TEAMID1234.com.example.app".into()));
        base.insert("get-task-allow".into(), Value::Boolean(true));
        base.insert("keychain-access-groups".into(), Value::Array(vec![Value::String("TEAMID1234.*".into())]));

        let mut extra = Dictionary::new();
        extra.insert("application-identifier".into(), Value::String("OTHER12345.com.example.app".into()));
        extra.insert("get-task-allow".into(), Value::Boolean(false));
        extra.insert(
            "keychain-access-groups".into(),
            Value::Array(vec![
                Value::String("$(AppIdentifierPrefix)com.example.shared".into()),
                Value::String("ABCDE12345.com.example.other".into()),
                Value::String("com.apple.token".into()),
            ]),
        );
        extra.insert("com.apple.security.application-groups".into(), Value::Array(vec![Value::String("group.com.example".into())]));

        let written = merge_extra_entitlements(&mut base, &extra, "TEAMID1234");
        assert_eq!(written.len(), 3);
        assert_eq!(base["application-identifier"], Value::String("TEAMID1234.com.example.app".into()));
        assert_eq!(base["get-task-allow"], Value::Boolean(false));
        assert_eq!(
            base["keychain-access-groups"],
            Value::Array(vec![
                Value::String("TEAMID1234.com.example.shared".into()),
                Value::String("TEAMID1234.com.example.other".into()),
                Value::String("com.apple.token".into()),
            ])
        );
        assert_eq!(
            base["com.apple.security.application-groups"],
            Value::Array(vec![Value::String("group.com.example".into())])
        );
    }
}
