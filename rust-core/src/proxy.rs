//! Settings › Proxy: the C side of isideload's `proxy`, which also has the
//! requests that sign the developer disk image go through it.

use std::ffi::c_char;
use std::time::Duration;

use isideload::proxy::{answers, set, ProxyError, ProxyServer};
use isideload::sideload::cert_identity::APPLE_ROOT;

use crate::ffi_util::{cstr, req_str};

/// What a proxy is tried with: where the sources and the apps are, and where
/// Apple IDs sign in.
const GITHUB: &str = "raw.githubusercontent.com";
const APPLE: &str = "gsa.apple.com";

/// How long the proxy has to connect, and then the server to answer.
const WAIT: Duration = Duration::from_secs(8);

/// # Safety
/// `json` must be null or a valid C string.
unsafe fn read(json: *const c_char) -> Option<ProxyServer> {
    serde_json::from_str(&req_str(json)?).ok()
}

/// See `si_proxy_set`.
///
/// # Safety
/// `proxy` must be null or a valid C string.
pub unsafe fn set_ffi(proxy: *const c_char) -> i32 {
    if proxy.is_null() {
        set(None);
        idevice::tss::set_proxy(None);
        return 0;
    }
    let Some(proxy) = read(proxy) else { return 1 };
    let Ok(address) = proxy.url() else { return 1 };
    idevice::tss::set_proxy(Some(address.to_string()));
    set(Some(proxy));
    0
}

/// See `si_proxy_try`.
///
/// # Safety
/// `proxy` must be a valid C string, and the others null or valid pointers to
/// write to.
pub unsafe fn try_ffi(
    proxy: *const c_char,
    out_github: *mut i32,
    out_apple: *mut i32,
    out_error: *mut *mut c_char,
) -> i32 {
    let tried = match read(proxy) {
        None => Err(ProxyError::NotOne("its address isn't one".into())),
        Some(proxy) => std::panic::catch_unwind(|| {
            idevice_ffi::run_sync_local(answers(&proxy, [GITHUB, APPLE], &[APPLE_ROOT], WAIT))
        })
        .unwrap_or_else(|_| Err(ProxyError::Closed("it crashed".into()))),
    };
    match tried {
        Ok(there) => {
            for (out, there) in [out_github, out_apple].into_iter().zip(there) {
                if !out.is_null() {
                    *out = there.into();
                }
            }
            0
        }
        Err(why) => {
            if !out_error.is_null() {
                *out_error = cstr(why.to_string());
            }
            match why {
                ProxyError::Unreachable(_) => 1,
                ProxyError::NotOne(_) => 2,
                ProxyError::Login(_) => 3,
                ProxyError::Closed(_) => 4,
                ProxyError::Late => 5,
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::ffi::CString;

    #[test]
    fn only_a_proxy_is_taken() {
        let set = |json: &str| unsafe { set_ffi(CString::new(json).unwrap().as_ptr()) };
        assert_eq!(set(r#"{"kind":"http","host":"127.0.0.1","port":8080,"user":"me","password":"x"}"#), 0);
        assert_eq!(set(r#"{"kind":"ftp","host":"127.0.0.1","port":21}"#), 1);
        assert_eq!(set(r#"{"kind":"http","host":"no host","port":80}"#), 1);
        assert_eq!(set(""), 1);
        assert_eq!(unsafe { set_ffi(std::ptr::null()) }, 0);
    }

    #[test]
    fn one_that_is_not_there_says_so() {
        let port = std::net::TcpListener::bind("127.0.0.1:0").unwrap().local_addr().unwrap().port();
        let json = CString::new(format!(r#"{{"kind":"socks5","host":"127.0.0.1","port":{port}}}"#)).unwrap();
        let (mut github, mut apple, mut error) = (0, 0, std::ptr::null_mut());
        let said = unsafe { try_ffi(json.as_ptr(), &mut github, &mut apple, &mut error) };
        assert_eq!((said, github, apple), (1, 0, 0));
        unsafe { crate::ffi_util::string_free(error) };
    }
}
