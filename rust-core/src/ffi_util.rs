//! Shared helpers for the FFI boundary: C strings, and a random UUID.

use std::ffi::{c_char, CStr, CString};

/// Allocate a C string the caller frees with `si_string_free`; an interior NUL
/// collapses to an empty string rather than panicking.
pub fn cstr(s: impl Into<Vec<u8>>) -> *mut c_char {
    CString::new(s).unwrap_or_default().into_raw()
}

/// Read a C string, falling back to `default` when null, empty or not UTF-8.
///
/// # Safety
/// `p` must be null or point to a valid NUL-terminated C string.
#[allow(dead_code)]
pub unsafe fn opt_str(p: *const c_char, default: &str) -> String {
    if p.is_null() {
        return default.to_string();
    }
    match CStr::from_ptr(p).to_str() {
        Ok(s) if !s.is_empty() => s.to_string(),
        _ => default.to_string(),
    }
}

/// Read a required C string, returning `None` when null or invalid.
///
/// # Safety
/// `p` must be null or point to a valid NUL-terminated C string.
#[allow(dead_code)]
pub unsafe fn req_str(p: *const c_char) -> Option<String> {
    if p.is_null() {
        return None;
    }
    CStr::from_ptr(p).to_str().ok().map(|s| s.to_string())
}

/// Free a heap C string previously produced by `cstr`.
///
/// # Safety
/// `p` must be null or a pointer returned by `cstr`/`into_raw`.
pub unsafe fn string_free(p: *mut c_char) {
    if !p.is_null() {
        drop(CString::from_raw(p));
    }
}

/// A random UUID, in capitals as Apple writes them.
pub fn uuid() -> Result<String, String> {
    let mut bytes = [0u8; 16];
    getrandom::getrandom(&mut bytes).map_err(|e| e.to_string())?;
    bytes[6] = bytes[6] & 0x0F | 0x40;
    bytes[8] = bytes[8] & 0x3F | 0x80;
    let hex = hex::encode_upper(bytes);
    Ok([&hex[..8], &hex[8..12], &hex[12..16], &hex[16..20], &hex[20..]].join("-"))
}
