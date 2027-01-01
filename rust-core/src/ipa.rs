//! Unpacking an IPA ahead of signing, for an app the user changes first
//! (the Install tab's "Customize" sheet: name, bundle ID, icon, removed
//! frameworks and so on).
//!
//! `Sideloader::sign_app` takes an `.ipa` or a `.app` directory: given a file,
//! it unpacks it to `<temp>/<uuid>_extracted/Payload/<name>.app` and signs
//! that; given a directory, it signs the directory where it is. Unpacking here
//! the same way lets Swift change the bundle in between, and the signed bundle
//! lands where an unchanged one would, so the cleanup that follows an install
//! or a refresh still finds it.

use std::ffi::c_char;
use std::panic::{catch_unwind, AssertUnwindSafe};
use std::path::PathBuf;

use isideload::sideload::application::Application;

use crate::error_text::report_text;
use crate::ffi_util::{cstr, req_str};

/// Unpack the IPA at `ipa_path`, setting `*out_app_path` to its `.app`, with
/// its Apple Watch app when `keep_watch` is set: `sign_app` leaves it out of an
/// IPA by itself, but signs a folder as it is.
///
/// # Safety
/// `ipa_path` must be a valid C string; out pointers must be valid.
pub unsafe fn extract_ipa(
    ipa_path: *const c_char,
    keep_watch: bool,
    out_app_path: *mut *mut c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    let Some(path) = req_str(ipa_path).filter(|p| !p.is_empty()) else {
        *out_error = cstr("no IPA path");
        return 2;
    };
    let result = catch_unwind(AssertUnwindSafe(|| {
        tracing::info!("Unpacking {path} to change it before signing");
        Application::open(PathBuf::from(&path), keep_watch)
            .map(|app| app.into_bundle_dir().to_string_lossy().to_string())
            .map_err(|e| report_text(&e))
    }));
    match result {
        Ok(Ok(app)) => {
            *out_app_path = cstr(app);
            0
        }
        Ok(Err(e)) => {
            *out_error = cstr(format!("couldn't unpack the IPA: {e}"));
            1
        }
        Err(_) => {
            *out_error = cstr("panic while unpacking the IPA");
            2
        }
    }
}
