//! What a user can set by hand of the device a sign-in reports to Apple
//! (SideStore's "client config", siboot's too), in place of this crate's own
//! values.

use serde::{Deserialize, Serialize};

/// The fields, by the names SideStore's config file has for them, each with the
/// header it goes in. An empty one is this crate's own value.
#[derive(Serialize, Deserialize, Debug, Clone, Default, PartialEq, Eq)]
#[serde(default)]
pub struct ClientConfig {
    /// `X-Mme-Client-Info`, for every server, whatever it names itself.
    #[serde(rename = "clientInfo")]
    pub client_info: String,
    /// `User-Agent`.
    #[serde(rename = "userAgent")]
    pub user_agent: String,
    /// `X-Mme-Device-Id`.
    #[serde(rename = "customDeviceID")]
    pub device_id: String,
    /// `X-Apple-I-MD-LU`.
    #[serde(rename = "customLocalUserID")]
    pub local_user_id: String,
    /// `X-Apple-I-SRL-NO`.
    #[serde(rename = "customSerialNumber")]
    pub serial_number: String,
    /// `X-Apple-I-MD-RINFO`.
    #[serde(rename = "customRoutingInfo")]
    pub routing_info: String,
    /// `X-Apple-Locale`, and `loc` in the sign-in requests.
    #[serde(rename = "customLocale")]
    pub locale: String,
    /// `X-Apple-I-TimeZone`.
    #[serde(rename = "customTimeZone")]
    pub time_zone: String,
    /// `X-Xcode-Version`.
    #[serde(rename = "customXcodeVersion")]
    pub xcode_version: String,
}

impl ClientConfig {
    /// Each field's header and value, set or not.
    fn fields(&self) -> [(&'static str, &str); 9] {
        [
            ("X-Mme-Client-Info", &self.client_info),
            ("User-Agent", &self.user_agent),
            ("X-Mme-Device-Id", &self.device_id),
            ("X-Apple-I-MD-LU", &self.local_user_id),
            ("X-Apple-I-SRL-NO", &self.serial_number),
            ("X-Apple-I-MD-RINFO", &self.routing_info),
            ("X-Apple-Locale", &self.locale),
            ("X-Apple-I-TimeZone", &self.time_zone),
            ("X-Xcode-Version", &self.xcode_version),
        ]
    }

    /// The header of the first field whose value none can hold: one that isn't
    /// printable ASCII on one line.
    pub fn unusable(&self) -> Option<&'static str> {
        self.fields()
            .into_iter()
            .find(|(_, value)| !value.bytes().all(|b| (b' '..=b'~').contains(&b)))
            .map(|(header, _)| header)
    }

    /// The headers sent only when they're set by hand, with every request that
    /// carries anisette data.
    pub fn extra_headers(&self) -> Vec<(&'static str, &str)> {
        self.fields()
            .into_iter()
            .filter(|(header, value)| {
                !value.is_empty()
                    && !matches!(
                        *header,
                        "X-Mme-Client-Info" | "User-Agent" | "X-Mme-Device-Id" | "X-Xcode-Version"
                    )
            })
            .collect()
    }

    /// The fields set by hand that say which device it is, a line for each, or
    /// "" for none. An anisette identity, and a developer token issued to it,
    /// belong to the device they were made as.
    pub fn device(&self) -> String {
        self.fields()
            .into_iter()
            .filter(|(header, value)| {
                !value.is_empty()
                    && matches!(
                        *header,
                        "X-Mme-Client-Info" | "X-Mme-Device-Id" | "X-Apple-I-MD-LU" | "X-Apple-I-SRL-NO"
                    )
            })
            .map(|(header, value)| format!("\n{header}: {value}"))
            .collect()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn reads_sidestores_file_and_leaves_out_the_rest() {
        let config: ClientConfig = serde_json::from_str(
            r#"{"clientInfo": "<iMac20,1> <Mac OS X;15.1;24B83> <x>", "customDeviceID": "ID", "other": 1}"#,
        )
        .unwrap();
        assert_eq!(config.client_info, "<iMac20,1> <Mac OS X;15.1;24B83> <x>");
        assert_eq!(config.device_id, "ID");
        assert_eq!(config.user_agent, "");
    }

    #[test]
    fn only_what_says_which_device_it_is_makes_another() {
        let mut config = ClientConfig::default();
        assert_eq!(config.device(), "");
        assert!(config.extra_headers().is_empty());
        config.locale = "it_IT".into();
        config.user_agent = "mine/1.0".into();
        config.xcode_version = "26.0 (26A242)".into();
        config.routing_info = "50660608".into();
        assert_eq!(config.device(), "");
        assert_eq!(
            config.extra_headers(),
            [("X-Apple-I-MD-RINFO", "50660608"), ("X-Apple-Locale", "it_IT")]
        );
        config.serial_number = "C02ABC".into();
        config.client_info = "<x>".into();
        assert_eq!(config.device(), "\nX-Mme-Client-Info: <x>\nX-Apple-I-SRL-NO: C02ABC");
    }

    #[test]
    fn values_no_header_can_hold_are_found() {
        let mut config = ClientConfig { locale: "it_IT".into(), ..Default::default() };
        assert_eq!(config.unusable(), None);
        for bad in ["two\nlines", "naïve", "tab\there"] {
            config.serial_number = bad.into();
            assert_eq!(config.unusable(), Some("X-Apple-I-SRL-NO"), "{bad}");
        }
    }
}
