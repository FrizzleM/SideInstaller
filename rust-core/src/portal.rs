//! What the Developer portal page shows and changes: the team's App IDs,
//! provisioning profiles, app groups and devices, as Apple keeps them. Its
//! certificates are `certs.rs`' and capabilities `entitlements.rs`'.
//!
//! One function crosses the FFI: Swift sends a request as JSON (`Request`) and
//! gets the answer as JSON. Each request is one call to Apple, made with the
//! certificate session's sign-in and team, and what Apple says when it refuses
//! comes back in its own words.
//!
//! The calls are the ones SideStore's portal page makes (its library SideSign),
//! ported from siboot (`ashell/siboot/apple/portal.py` and `devportal.py` in
//! FrizzleM/siboot). `Request::call` and `Request::answer` don't ask anything,
//! so the tests cover what's sent and what's read without Apple.

use std::ffi::c_char;
use std::panic::{catch_unwind, AssertUnwindSafe};

use base64::{prelude::BASE64_STANDARD, Engine as _};
use isideload::dev::developer_session::DeveloperSession;
use isideload::dev::device_type::{dev_url, DeveloperDeviceType};
use isideload::SideloadError;
use plist::{Dictionary, Value};
use rootcause::Report;
use serde::Deserialize;
use serde_json::json;

use crate::certs::CertSession;
use crate::error_text::report_text;
use crate::ffi_util::{cstr, req_str};

/// An App ID's App Groups capability, as Apple's `features` name it.
const APP_GROUPS: &str = "APG3427HIY";

/// The names of an App ID's capabilities, by the keys Apple's `features` has
/// them under (fastlane's spaceship, `AppService`). Apple's own names, so
/// they aren't translated.
const FEATURES: [(&str, &str); 22] = [
    (APP_GROUPS, "App Groups"),
    ("SKC3T5S89Y", "Associated Domains"),
    ("CPEQ28MX4E", "AutoFill Credential Provider"),
    ("AWEQ28MY3E", "Access Wi-Fi Information"),
    ("OM633U5T5G", "Apple Pay"),
    ("PKTJAN2017", "ClassKit"),
    ("dataProtection", "Data Protection"),
    ("gameCenter", "Game Center"),
    ("HK421J6T7P", "HealthKit"),
    ("homeKit", "HomeKit"),
    ("HSC639VEI8", "Hotspot"),
    ("iCloud", "iCloud"),
    ("inAppPurchase", "In-App Purchase"),
    ("IAD53UNK2F", "Inter-App Audio"),
    ("MP49FN762P", "Multipath"),
    ("NWEXT04537", "Network Extensions"),
    ("NFCTRMAY17", "NFC Tag Reading"),
    ("V66P55NK2I", "Personal VPN"),
    ("push", "Push Notifications"),
    ("SI015DKUHP", "Siri"),
    ("passbook", "Wallet"),
    ("WC421J6T7P", "Wireless Accessory Configuration"),
];

/// One thing the page asks for. Every `id` is Apple's own for the entry, from
/// the list it's in.
#[derive(Deserialize, Debug)]
#[serde(tag = "op", rename_all = "snake_case")]
enum Request {
    AppIds,
    Profiles,
    Groups,
    Devices,
    AddAppId {
        identifier: String,
        name: String,
    },
    DeleteAppId {
        id: String,
    },
    /// The app groups an App ID has now. Apple lists them nowhere but in its
    /// profile, which is made or renewed as it's asked for.
    AppGroupsOf {
        id: String,
    },
    /// The app groups an App ID may use: these, in place of the ones it had.
    /// `grouped` is false when its App Groups capability is off still.
    SetGroups {
        id: String,
        groups: Vec<String>,
        grouped: bool,
    },
    /// An App ID's own profile, the file.
    AppProfile {
        id: String,
    },
    /// One of the listed profiles, the file.
    Profile {
        id: String,
    },
    DeleteProfile {
        id: String,
    },
    AddGroup {
        identifier: String,
        name: String,
    },
    RenameGroup {
        id: String,
        identifier: String,
        name: String,
    },
    DeleteGroup {
        id: String,
    },
    AddDevice {
        udid: String,
        name: String,
        #[serde(default)]
        tv: bool,
    },
    RenameDevice {
        udid: String,
        id: String,
        name: String,
        status: String,
    },
    /// Takes a device off the team. Apple may keep it listed as disabled: its
    /// website's Disable is this call too (fastlane).
    DeleteDevice {
        udid: String,
        id: String,
    },
}

/// Strings for a request's body.
fn body<'a>(fields: impl IntoIterator<Item = (&'a str, &'a str)>) -> Dictionary {
    fields
        .into_iter()
        .map(|(key, value)| (key.to_string(), Value::from(value)))
        .collect()
}

/// How the calls that change a device name it. Not every listed one has an id.
fn device<'a>(udid: &'a str, id: &'a str) -> Dictionary {
    let mut out = body([("deviceNumber", udid)]);
    if !id.is_empty() {
        out.insert("deviceId".into(), id.into());
    }
    out
}

/// Apple takes letters, digits and spaces in the name of an App ID or an app
/// group, and refuses the rest with error 35.
fn clean_name(name: &str) -> String {
    let spaced: String = name
        .chars()
        .map(|c| if c.is_ascii_alphanumeric() { c } else { ' ' })
        .collect();
    let words: Vec<&str> = spaced.split_whitespace().collect();
    let joined: String = words.join(" ").chars().take(60).collect();
    match joined.trim_end() {
        "" => "App".to_string(),
        cleaned => cleaned.to_string(),
    }
}

impl Request {
    /// The endpoint, and what's sent with it besides the team.
    fn call(&self) -> (&'static str, Dictionary) {
        match self {
            Request::AppIds => ("listAppIds", Dictionary::new()),
            Request::Groups => ("listApplicationGroups", Dictionary::new()),
            Request::Devices => ("listDevices", Dictionary::new()),
            Request::Profiles => {
                // Without it, those Apple keeps for Xcode are left out: all a
                // free team has.
                let mut sent = Dictionary::new();
                sent.insert("includeTeamProfiles".into(), true.into());
                ("listProvisioningProfiles", sent)
            }
            Request::AddAppId { identifier, name } => (
                "addAppId",
                body([("identifier", identifier.trim()), ("name", &clean_name(name))]),
            ),
            Request::DeleteAppId { id } => ("deleteAppId", body([("appIdId", id.as_str())])),
            Request::AppGroupsOf { id } | Request::AppProfile { id } => (
                "downloadTeamProvisioningProfile",
                body([("appIdId", id.as_str())]),
            ),
            Request::SetGroups { id, groups, .. } => {
                let mut sent = body([("appIdId", id.as_str())]);
                let ids = groups.iter().map(|g| Value::from(g.as_str())).collect();
                sent.insert("applicationGroups".into(), Value::Array(ids));
                ("assignApplicationGroupToAppId", sent)
            }
            Request::Profile { id } => (
                "downloadProvisioningProfile",
                body([("provisioningProfileId", id.as_str())]),
            ),
            Request::DeleteProfile { id } => (
                "deleteProvisioningProfile",
                body([("provisioningProfileId", id.as_str())]),
            ),
            Request::AddGroup { identifier, name } => (
                "addApplicationGroup",
                body([("identifier", identifier.trim()), ("name", &clean_name(name))]),
            ),
            Request::RenameGroup { id, identifier, name } => (
                "updateApplicationGroup",
                body([
                    ("applicationGroup", id.as_str()),
                    ("identifier", identifier),
                    ("name", &clean_name(name)),
                ]),
            ),
            Request::DeleteGroup { id } => (
                "deleteApplicationGroup",
                body([("applicationGroup", id.as_str())]),
            ),
            Request::AddDevice { udid, name, tv } => {
                let mut sent = body([
                    ("deviceNumber", udid.trim()),
                    ("name", name.trim()),
                    ("DTDK_Platform", if *tv { "tvos" } else { "ios" }),
                ]);
                if *tv {
                    sent.insert("subPlatform".into(), "tvOS".into());
                }
                ("addDevice", sent)
            }
            Request::RenameDevice { udid, id, name, status } => {
                let mut sent = device(udid, id);
                sent.insert("name".into(), name.trim().into());
                if !status.is_empty() {
                    sent.insert("status".into(), status.as_str().into());
                }
                ("updateDevice", sent)
            }
            Request::DeleteDevice { udid, id } => ("deleteDevice", device(udid, id)),
        }
    }

    /// What Swift gets for Apple's `reply`: `{}` for a change Apple made.
    fn answer(&self, reply: &Dictionary) -> Result<serde_json::Value, String> {
        Ok(match self {
            Request::AppIds => json!({
                "app_ids": entries(reply, "appIds").map(app_id).collect::<Vec<_>>(),
                // How many more Apple lets the team register now.
                "left": reply.get("availableQuantity").and_then(Value::as_signed_integer).map(|n| n.max(0)),
            }),
            Request::Profiles => json!({
                "profiles": entries(reply, "provisioningProfiles").map(profile).collect::<Vec<_>>(),
            }),
            Request::Groups => json!({
                "groups": entries(reply, "applicationGroupList").map(|g| json!({
                    "id": text(g, "applicationGroup"),
                    "identifier": text(g, "identifier"),
                    "name": text(g, "name"),
                })).collect::<Vec<_>>(),
            }),
            Request::Devices => json!({
                "devices": entries(reply, "devices").map(|d| {
                    // "c" for one in use, "r" ("d" in SideSign) for a disabled one.
                    let status = text(d, "status");
                    json!({
                        "id": text(d, "deviceId"),
                        "udid": text(d, "deviceNumber"),
                        "name": text(d, "name"),
                        "kind": text(d, "deviceClass"),
                        "disabled": matches!(status, "r" | "d"),
                        "status": status,
                    })
                }).collect::<Vec<_>>(),
            }),
            Request::AppGroupsOf { .. } => json!({ "groups": granted_groups(encoded(reply)?) }),
            Request::AppProfile { .. } | Request::Profile { .. } => {
                json!({ "file": BASE64_STANDARD.encode(encoded(reply)?) })
            }
            _ => json!({}),
        })
    }
}

fn text<'a>(entry: &'a Dictionary, key: &str) -> &'a str {
    entry.get(key).and_then(Value::as_string).unwrap_or_default()
}

/// The dictionaries in the list under `key`; none when there's no such list.
fn entries<'a>(reply: &'a Dictionary, key: &str) -> impl Iterator<Item = &'a Dictionary> {
    reply
        .get(key)
        .and_then(Value::as_array)
        .into_iter()
        .flatten()
        .filter_map(Value::as_dictionary)
}

/// A date as RFC 3339, "" when Apple gives none. The profiles' come as text or
/// as a date (SideSign).
fn date(entry: &Dictionary, key: &str) -> String {
    match entry.get(key) {
        Some(Value::Date(date)) => date.to_xml_format(),
        Some(Value::String(text)) => text.clone(),
        _ => String::new(),
    }
}

/// Whether a feature is on: Apple says true, or names how (iCloud's version,
/// Data Protection's level).
fn is_on(feature: &Value) -> bool {
    match feature {
        Value::Boolean(on) => *on,
        Value::String(how) => !matches!(how.to_ascii_lowercase().as_str(), "" | "false" | "off"),
        _ => false,
    }
}

fn app_id(entry: &Dictionary) -> serde_json::Value {
    let features = entry.get("features").and_then(Value::as_dictionary);
    let has = |key: &str| features.and_then(|f| f.get(key)).is_some_and(is_on);
    let on: Vec<&str> = FEATURES
        .iter()
        .filter(|(key, _)| has(key))
        .map(|(_, name)| *name)
        .collect();
    json!({
        "id": text(entry, "appIdId"),
        "identifier": text(entry, "identifier"),
        "name": text(entry, "name"),
        // Apple gives none on a paid team, whose App IDs stay.
        "expires": date(entry, "expirationDate"),
        "capabilities": on,
        "grouped": has(APP_GROUPS),
    })
}

fn profile(entry: &Dictionary) -> serde_json::Value {
    let app = entry.get("appId").and_then(Value::as_dictionary);
    json!({
        "id": text(entry, "provisioningProfileId"),
        "name": text(entry, "name"),
        "uuid": text(entry, "UUID"),
        "identifier": app.map(|a| text(a, "identifier")).unwrap_or_default(),
        // Made and renewed by Apple for Xcode, rather than by hand.
        "managed": entry.get("isTeamProfile").and_then(Value::as_boolean) == Some(true),
        "expires": date(entry, "dateExpire"),
    })
}

/// The .mobileprovision in Apple's reply.
fn encoded(reply: &Dictionary) -> Result<&[u8], String> {
    reply
        .get("provisioningProfile")
        .and_then(Value::as_dictionary)
        .and_then(|p| p.get("encodedProfile"))
        .and_then(Value::as_data)
        .ok_or_else(|| "Apple sent no provisioning profile.".to_string())
}

/// The app groups a .mobileprovision grants. Its plist is inside a CMS
/// signature, in one piece.
fn granted_groups(file: &[u8]) -> Vec<String> {
    let find = |needle: &[u8]| file.windows(needle.len()).position(|w| w == needle);
    let end = b"</plist>";
    let plist = match (find(b"<?xml"), find(end)) {
        (Some(from), Some(to)) if from < to => plist::from_bytes::<Dictionary>(&file[from..to + end.len()]),
        _ => return Vec::new(),
    };
    let Ok(plist) = plist else { return Vec::new() };
    let mut groups: Vec<String> = plist
        .get("Entitlements")
        .and_then(Value::as_dictionary)
        .and_then(|e| e.get("com.apple.security.application-groups"))
        .and_then(Value::as_array)
        .into_iter()
        .flatten()
        .filter_map(|g| g.as_string().map(str::to_string))
        .collect();
    groups.sort();
    groups
}

/// What Apple said, when it's Apple that refused; everything that went wrong
/// otherwise.
fn words(report: &Report) -> String {
    let refusal = report.iter_reports().find_map(|node| {
        match node.downcast_current_context::<SideloadError>() {
            Some(SideloadError::DeveloperError(code, said)) => Some((*code, said.clone())),
            _ => None,
        }
    });
    match refusal {
        // The code stays: Swift signs in again on an expired session's (1100).
        Some((code, said)) => format!("{} (Apple code {code})", said.trim()),
        None => report_text(report),
    }
}

async fn send(
    dev: &mut DeveloperSession,
    team_id: &str,
    endpoint: &str,
    mut sent: Dictionary,
) -> Result<Dictionary, String> {
    sent.insert("teamId".into(), team_id.into());
    dev.send_dev_request_no_response(&dev_url(endpoint, DeveloperDeviceType::Ios), sent)
        .await
        .map_err(|e| words(&e))
}

/// Ask Apple for what `request` (JSON, see [`Request`]) wants, or to change
/// it. The answer is JSON in `*out_json`: the list, the file in base64, or
/// `{}` for a change.
///
/// # Safety
/// `session` must be a valid pointer from `cert_signin`; `request` a valid C
/// string; out pointers valid.
pub unsafe fn portal(
    session: *mut CertSession,
    request: *const c_char,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    if session.is_null() {
        *out_error = cstr("null session");
        return 2;
    }
    let session = &mut *session;
    let request: Request = match serde_json::from_str(&req_str(request).unwrap_or_default()) {
        Ok(request) => request,
        Err(e) => {
            *out_error = cstr(format!("unreadable portal request: {e}"));
            return 2;
        }
    };

    let result = catch_unwind(AssertUnwindSafe(|| {
        let (rt, dev, team) = (&session.rt, &mut session.dev, &session.team);
        rt.block_on(async {
            if let Request::SetGroups { id, groups, grouped: false } = &request {
                if !groups.is_empty() {
                    let mut on = body([("appIdId", id.as_str())]);
                    on.insert(APP_GROUPS.into(), true.into());
                    send(dev, &team.team_id, "updateAppId", on).await?;
                }
            }
            let (endpoint, sent) = request.call();
            let reply = send(dev, &team.team_id, endpoint, sent).await?;
            tracing::info!("Developer portal: {endpoint} done");
            request.answer(&reply).map(|answer| answer.to_string())
        })
    }));

    match result {
        Ok(Ok(json)) => {
            *out_json = cstr(json);
            0
        }
        Ok(Err(e)) => {
            *out_error = cstr(e);
            1
        }
        Err(_) => {
            *out_error = cstr("panic while asking Apple's developer portal");
            2
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use rootcause::prelude::*;

    fn request(json: serde_json::Value) -> Request {
        serde_json::from_value(json).expect("a request")
    }

    fn reply(xml: &str) -> Dictionary {
        let text = format!(
            "<?xml version=\"1.0\" encoding=\"UTF-8\"?><plist version=\"1.0\"><dict>{xml}</dict></plist>"
        );
        plist::from_bytes(text.as_bytes()).expect("a plist")
    }

    /// The endpoint and the strings sent, in order; lists joined with commas.
    fn sent(json: serde_json::Value) -> (&'static str, Vec<(String, String)>) {
        let (endpoint, body) = request(json).call();
        let shown = |v: &Value| match v {
            Value::Array(list) => list.iter().filter_map(Value::as_string).collect::<Vec<_>>().join(","),
            Value::Boolean(b) => b.to_string(),
            other => other.as_string().unwrap_or("?").to_string(),
        };
        let mut fields: Vec<(String, String)> = body.iter().map(|(k, v)| (k.clone(), shown(v))).collect();
        fields.sort();
        (endpoint, fields)
    }

    fn fields(list: &[(&str, &str)]) -> Vec<(String, String)> {
        list.iter().map(|(k, v)| (k.to_string(), v.to_string())).collect()
    }

    #[test]
    fn each_list_asks_its_endpoint() {
        assert_eq!(sent(json!({"op": "app_ids"})), ("listAppIds", vec![]));
        assert_eq!(sent(json!({"op": "groups"})), ("listApplicationGroups", vec![]));
        assert_eq!(sent(json!({"op": "devices"})), ("listDevices", vec![]));
        assert_eq!(
            sent(json!({"op": "profiles"})),
            ("listProvisioningProfiles", fields(&[("includeTeamProfiles", "true")]))
        );
    }

    #[test]
    fn app_ids_are_registered_by_a_name_apple_takes() {
        assert_eq!(
            sent(json!({"op": "add_app_id", "identifier": " com.example.three ", "name": "Tom's app"})),
            ("addAppId", fields(&[("identifier", "com.example.three"), ("name", "Tom s app")]))
        );
        assert_eq!(clean_name("  YouTube   Music+ "), "YouTube Music");
        assert_eq!(clean_name("微信"), "App");
        assert_eq!(clean_name(&"a".repeat(80)).len(), 60);
        assert_eq!(
            sent(json!({"op": "delete_app_id", "id": "A2"})),
            ("deleteAppId", fields(&[("appIdId", "A2")]))
        );
    }

    #[test]
    fn app_groups_are_set_together_and_changed_one_by_one() {
        assert_eq!(
            sent(json!({"op": "set_groups", "id": "A1", "groups": ["G2", "G1"], "grouped": true})),
            (
                "assignApplicationGroupToAppId",
                fields(&[("appIdId", "A1"), ("applicationGroups", "G2,G1")])
            )
        );
        // None at all is an empty list, which takes away the ones it had.
        assert_eq!(
            sent(json!({"op": "set_groups", "id": "A1", "groups": [], "grouped": true})).1,
            fields(&[("appIdId", "A1"), ("applicationGroups", "")])
        );
        assert_eq!(
            sent(json!({"op": "add_group", "identifier": "group.com.example.three", "name": "Three"})),
            (
                "addApplicationGroup",
                fields(&[("identifier", "group.com.example.three"), ("name", "Three")])
            )
        );
        assert_eq!(
            sent(json!({"op": "rename_group", "id": "G1", "identifier": "group.com.example.one", "name": "First!"})),
            (
                "updateApplicationGroup",
                fields(&[
                    ("applicationGroup", "G1"),
                    ("identifier", "group.com.example.one"),
                    ("name", "First")
                ])
            )
        );
        assert_eq!(
            sent(json!({"op": "delete_group", "id": "G2"})),
            ("deleteApplicationGroup", fields(&[("applicationGroup", "G2")]))
        );
    }

    #[test]
    fn devices_are_named_by_udid_and_id() {
        let udid = "00008030-00AABBCCDDEE002E";
        assert_eq!(
            sent(json!({"op": "add_device", "udid": format!(" {udid} "), "name": "Tom’s iPad"})),
            (
                "addDevice",
                fields(&[("DTDK_Platform", "ios"), ("deviceNumber", udid), ("name", "Tom’s iPad")])
            )
        );
        assert_eq!(
            sent(json!({"op": "add_device", "udid": udid, "name": "TV", "tv": true})).1,
            fields(&[
                ("DTDK_Platform", "tvos"),
                ("deviceNumber", udid),
                ("name", "TV"),
                ("subPlatform", "tvOS")
            ])
        );
        assert_eq!(
            sent(json!({"op": "rename_device", "udid": udid, "id": "D2", "name": "Older", "status": "r"})),
            (
                "updateDevice",
                fields(&[("deviceId", "D2"), ("deviceNumber", udid), ("name", "Older"), ("status", "r")])
            )
        );
        // One Apple lists without an id goes by its UDID alone.
        assert_eq!(
            sent(json!({"op": "delete_device", "udid": udid, "id": ""})),
            ("deleteDevice", fields(&[("deviceNumber", udid)]))
        );
    }

    #[test]
    fn app_ids_come_with_their_capabilities_and_the_room_left() {
        let reply = reply(
            "<key>availableQuantity</key><integer>8</integer><key>appIds</key><array>\
             <dict><key>appIdId</key><string>A1</string><key>identifier</key><string>com.example.one</string>\
             <key>name</key><string>One</string><key>expirationDate</key><date>2030-01-02T03:04:05Z</date>\
             <key>features</key><dict><key>APG3427HIY</key><true/><key>push</key><false/>\
             <key>dataProtection</key><string></string><key>inAppPurchase</key><true/>\
             <key>iCloud</key><string>2</string></dict></dict>\
             <dict><key>appIdId</key><string>A2</string><key>identifier</key><string>com.example.two</string>\
             <key>name</key><string>Two</string></dict><string>not an App ID</string></array>",
        );
        let answer = request(json!({"op": "app_ids"})).answer(&reply).unwrap();
        assert_eq!(answer["left"], 8);
        assert_eq!(
            answer["app_ids"],
            json!([
                {"id": "A1", "identifier": "com.example.one", "name": "One", "expires": "2030-01-02T03:04:05Z",
                 "capabilities": ["App Groups", "iCloud", "In-App Purchase"], "grouped": true},
                {"id": "A2", "identifier": "com.example.two", "name": "Two", "expires": "",
                 "capabilities": [], "grouped": false},
            ])
        );
        // Apple says nothing of it for a team without the weekly limit.
        assert!(request(json!({"op": "app_ids"})).answer(&Dictionary::new()).unwrap()["left"].is_null());
    }

    #[test]
    fn profiles_tell_apples_from_those_made_by_hand() {
        let reply = reply(
            "<key>provisioningProfiles</key><array>\
             <dict><key>provisioningProfileId</key><string>P1</string><key>name</key><string>iOS Team</string>\
             <key>UUID</key><string>U1</string><key>isTeamProfile</key><true/>\
             <key>dateExpire</key><date>2030-01-02T03:04:05Z</date>\
             <key>appId</key><dict><key>identifier</key><string>com.example.one</string></dict></dict>\
             <dict><key>provisioningProfileId</key><string>P2</string><key>name</key><string>By hand</string>\
             <key>dateExpire</key><string>2030-01-02T03:04:05Z</string></dict></array>",
        );
        assert_eq!(
            request(json!({"op": "profiles"})).answer(&reply).unwrap()["profiles"],
            json!([
                {"id": "P1", "name": "iOS Team", "uuid": "U1", "identifier": "com.example.one",
                 "managed": true, "expires": "2030-01-02T03:04:05Z"},
                {"id": "P2", "name": "By hand", "uuid": "", "identifier": "",
                 "managed": false, "expires": "2030-01-02T03:04:05Z"},
            ])
        );
    }

    #[test]
    fn a_disabled_device_is_told_from_one_in_use() {
        let reply = reply(
            "<key>devices</key><array>\
             <dict><key>deviceId</key><string>D1</string><key>deviceNumber</key><string>U1</string>\
             <key>name</key><string>My iPhone</string><key>deviceClass</key><string>iphone</string>\
             <key>status</key><string>c</string></dict>\
             <dict><key>deviceNumber</key><string>U2</string><key>status</key><string>r</string></dict></array>",
        );
        assert_eq!(
            request(json!({"op": "devices"})).answer(&reply).unwrap()["devices"],
            json!([
                {"id": "D1", "udid": "U1", "name": "My iPhone", "kind": "iphone", "status": "c", "disabled": false},
                {"id": "", "udid": "U2", "name": "", "kind": "", "status": "r", "disabled": true},
            ])
        );
    }

    #[test]
    fn a_profile_is_a_file_and_says_its_app_groups() {
        let plist = "<?xml version=\"1.0\" encoding=\"UTF-8\"?><plist version=\"1.0\"><dict>\
                     <key>Entitlements</key><dict><key>com.apple.security.application-groups</key>\
                     <array><string>group.two</string><string>group.one</string></array></dict></dict></plist>";
        // As Apple sends it: the plist with the bytes of a signature around it.
        let mut file = vec![0x30, 0x82, 0xFF, 0x00];
        file.extend_from_slice(plist.as_bytes());
        file.extend_from_slice(&[0xA0, 0x82, 0x00]);
        let mut sent = Dictionary::new();
        sent.insert("encodedProfile".into(), Value::Data(file.clone()));
        let mut reply = Dictionary::new();
        reply.insert("provisioningProfile".into(), Value::Dictionary(sent));

        assert_eq!(
            request(json!({"op": "app_groups_of", "id": "A1"})).answer(&reply).unwrap(),
            json!({"groups": ["group.one", "group.two"]})
        );
        for op in ["app_profile", "profile"] {
            assert_eq!(
                request(json!({"op": op, "id": "P1"})).answer(&reply).unwrap(),
                json!({"file": BASE64_STANDARD.encode(&file)})
            );
        }
        assert_eq!(
            request(json!({"op": "profile", "id": "P1"})).answer(&Dictionary::new()),
            Err("Apple sent no provisioning profile.".to_string())
        );
        assert!(granted_groups(b"no plist in here").is_empty());
        assert!(granted_groups(b"</plist><?xml").is_empty());
    }

    #[test]
    fn a_change_apple_made_says_nothing() {
        assert_eq!(
            request(json!({"op": "delete_group", "id": "G1"})).answer(&Dictionary::new()),
            Ok(json!({}))
        );
        assert!(serde_json::from_str::<Request>(r#"{"op": "drop_everything"}"#).is_err());
    }

    #[test]
    fn apples_refusal_is_said_in_its_words() {
        let refused = || -> Result<(), Report> {
            let said = "An App ID with Identifier 'com.example.x' is not available. ".to_string();
            Err(report!(SideloadError::DeveloperError(9400, said)))?;
            Ok(())
        };
        let report = refused().context("Failed to add developer app ID").unwrap_err();
        assert_eq!(
            words(&report.into_dynamic()),
            "An App ID with Identifier 'com.example.x' is not available. (Apple code 9400)"
        );
        let lost = || -> Result<(), Report> {
            Err(report!("Developer request failed"))?;
            Ok(())
        };
        assert!(words(&lost().unwrap_err()).contains("Developer request failed"));
    }
}
