//! What the user set by hand of the device sign-in reports to Apple (Settings
//! › Anisette Server › Client config), for every sign-in from now on. The
//! fields are SideStore's: see isideload's `ClientConfig`.

use std::ffi::{c_char, CStr};
use std::panic::{catch_unwind, AssertUnwindSafe};
use std::sync::RwLock;

use isideload::anisette::{AnisetteClientInfo, ClientConfig};

use crate::error_text::report_text;
use crate::ffi_util::cstr;

static CONFIG: RwLock<Option<ClientConfig>> = RwLock::new(None);

/// What's set by hand now; every field empty when nothing is.
pub(crate) fn current() -> ClientConfig {
    CONFIG
        .read()
        .unwrap_or_else(|poisoned| poisoned.into_inner())
        .clone()
        .unwrap_or_default()
}

fn set_to(config: ClientConfig) -> Result<(), &'static str> {
    if let Some(header) = config.unusable() {
        return Err(header);
    }
    let named: Vec<&str> = config.extra_headers().iter().map(|(header, _)| *header).collect();
    tracing::info!(
        "Client config: {}",
        if config == ClientConfig::default() {
            "SideInstaller's own values".to_string()
        } else {
            // Not the values: they name a device.
            format!(
                "set by hand{}{}",
                if config.device().is_empty() { "" } else { ", as another device" },
                if named.is_empty() { String::new() } else { format!(", with {}", named.join(", ")) }
            )
        }
    );
    *CONFIG.write().unwrap_or_else(|poisoned| poisoned.into_inner()) = Some(config);
    Ok(())
}

/// Takes `json`, an object with any of `ClientConfig`'s fields, as the client
/// config. Returns 0, 1 when a value fits no header (its header's name goes to
/// `out_error`, and the config stays as it was), or 2 for what isn't that JSON.
///
/// # Safety
/// `json` must be null or a valid C string; `out_error` null or writable.
pub unsafe fn set(json: *const c_char, out_error: *mut *mut c_char) -> i32 {
    if json.is_null() {
        return 2;
    }
    let Ok(config) = serde_json::from_slice::<ClientConfig>(CStr::from_ptr(json).to_bytes()) else {
        return 2;
    };
    match set_to(config) {
        Ok(()) => 0,
        Err(header) => {
            if !out_error.is_null() {
                *out_error = cstr(header);
            }
            1
        }
    }
}

/// Asks the anisette server at `url` what it says it is (`/v3/client_info`):
/// `{"clientInfo": …, "userAgent": …}` in `out_json`. Returns 0, 1 when it
/// didn't say (`out_error`), or 2 for a null argument or a panic.
///
/// # Safety
/// `url` must be null or a valid C string; the out pointers must be writable.
pub unsafe fn of_server(
    url: *const c_char,
    out_json: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    if url.is_null() || out_json.is_null() || out_error.is_null() {
        return 2;
    }
    let url = CStr::from_ptr(url).to_string_lossy().trim().trim_end_matches('/').to_string();
    let asked = catch_unwind(AssertUnwindSafe(|| -> Result<String, String> {
        let rt = tokio::runtime::Builder::new_current_thread()
            .enable_all()
            .build()
            .map_err(|e| format!("failed to start runtime: {e}"))?;
        let info = rt.block_on(ask(&url))?;
        Ok(serde_json::json!({
            "clientInfo": info.client_info.trim(),
            "userAgent": info.user_agent.trim(),
        })
        .to_string())
    }));
    match asked {
        Ok(Ok(json)) => {
            *out_json = cstr(json);
            0
        }
        Ok(Err(error)) => {
            tracing::info!("Client config: {url} didn't say what it is: {error}");
            *out_error = cstr(error);
            1
        }
        Err(_) => 2,
    }
}

async fn ask(url: &str) -> Result<AnisetteClientInfo, String> {
    isideload::anisette::remote_v3::advertised_client_info(url)
        .await
        .map_err(|e| report_text(&e))
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::ffi::CString;

    /// One test for the lot: the config is the whole process's.
    #[test]
    fn takes_sidestores_fields_and_refuses_what_no_header_holds() {
        let set = |json: &str| {
            let json = CString::new(json).unwrap();
            let mut error: *mut c_char = std::ptr::null_mut();
            let rc = unsafe { set(json.as_ptr(), &mut error) };
            let said = if error.is_null() {
                String::new()
            } else {
                unsafe { CString::from_raw(error) }.into_string().unwrap()
            };
            (rc, said)
        };
        assert_eq!(set(r#"{"customDeviceID": "MINE", "customLocale": "it_IT"}"#), (0, String::new()));
        assert_eq!(current().device_id, "MINE");
        // A bad one leaves the last in place.
        assert_eq!(set(r#"{"customSerialNumber": "a\nb"}"#), (1, "X-Apple-I-SRL-NO".into()));
        assert_eq!(set("[]x"), (2, String::new()));
        assert_eq!(current().device_id, "MINE");
        assert_eq!(set("{}"), (0, String::new()));
        assert_eq!(current(), ClientConfig::default());
    }
}
