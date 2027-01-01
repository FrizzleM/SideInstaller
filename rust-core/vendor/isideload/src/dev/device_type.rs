use plist::{Dictionary, Value};

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum DeveloperDeviceType {
    Any,
    Ios,
    Tvos,
    Watchos,
}

impl DeveloperDeviceType {
    pub fn url_segment(&self) -> &'static str {
        match self {
            DeveloperDeviceType::Any => "",
            // An Apple TV's and an Apple Watch's requests go to the iOS
            // service as well, which `add_platform` tells what they're about.
            DeveloperDeviceType::Ios
            | DeveloperDeviceType::Tvos
            | DeveloperDeviceType::Watchos => "ios/",
        }
    }

    /// Says in a request's `body` that it's about an Apple TV or an Apple
    /// Watch, with the keys Xcode sends (AltSign's for the TV, BariStore's for
    /// the Watch). Nothing for an iPhone or iPad.
    pub fn add_platform(self, body: &mut Dictionary) {
        let keys: &[(&str, &str)] = match self {
            DeveloperDeviceType::Tvos => &[("DTDK_Platform", "tvos"), ("subPlatform", "tvOS")],
            DeveloperDeviceType::Watchos => &[("DTDK_Platform", "watchos")],
            DeveloperDeviceType::Any | DeveloperDeviceType::Ios => &[],
        };
        for (key, value) in keys {
            body.insert(key.to_string(), Value::String(value.to_string()));
        }
    }
}

pub fn dev_url(endpoint: &str, device_type: impl Into<Option<DeveloperDeviceType>>) -> String {
    format!(
        "https://developerservices2.apple.com/services/QH65B2/{}{}.action?clientId=XABBG36SBA",
        device_type
            .into()
            .unwrap_or(DeveloperDeviceType::Ios)
            .url_segment(),
        endpoint,
    )
}

/// URL of `path` on Xcode's JSON:API endpoint (`services/v1`), which
/// `DeveloperSession::send_services_request` talks to.
pub fn services_url(path: &str) -> String {
    format!("https://developerservices2.apple.com/services/v1/{path}")
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_tv_and_a_watch_are_told_in_the_body_not_the_address() {
        let ios = "https://developerservices2.apple.com/services/QH65B2/ios/addDevice.action?clientId=XABBG36SBA";
        for (device_type, keys) in [
            (DeveloperDeviceType::Ios, vec![]),
            (DeveloperDeviceType::Tvos, vec![("DTDK_Platform", "tvos"), ("subPlatform", "tvOS")]),
            (DeveloperDeviceType::Watchos, vec![("DTDK_Platform", "watchos")]),
        ] {
            assert_eq!(dev_url("addDevice", device_type), ios);
            let mut body = Dictionary::new();
            device_type.add_platform(&mut body);
            let sent: Vec<_> = body.iter().map(|(k, v)| (k.as_str(), v.as_string().unwrap())).collect();
            assert_eq!(sent, keys);
        }
        assert_eq!(dev_url("addDevice", None), ios);
    }
}
