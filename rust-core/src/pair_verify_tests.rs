//! What the RPPairing dial does with a pairing file the device refuses, against
//! a stand-in for the iPhone's pairing service on loopback.

use std::ffi::{c_char, c_void, CStr};
use std::io::{Read, Write};
use std::net::{Ipv4Addr, TcpListener, TcpStream};
use std::ptr::{null, null_mut};
use std::thread::JoinHandle;

use base64::Engine as _;
use idevice::remote_pairing::RpPairingFile;
use idevice_ffi::rp_pairing_file::RpPairingFileHandle;
use idevice_ffi::tunnel_provider::{tunnel_create_rppairing_multihost, TunnelFailureKind};
use idevice_ffi::util::{idevice_sockaddr, idevice_socklen_t};

/// TLV8 types of the pairing data (`remote_pairing/tlv.rs`).
const TLV_PUBLIC_KEY: u8 = 0x03;
const TLV_STATE: u8 = 0x06;
const TLV_ERROR: u8 = 0x07;

fn read_frame(s: &mut TcpStream) -> Option<String> {
    let mut head = [0u8; 11];
    s.read_exact(&mut head).ok()?;
    assert_eq!(&head[..9], b"RPPairing");
    let mut body = vec![0; u16::from_be_bytes([head[9], head[10]]) as usize];
    s.read_exact(&mut body).ok()?;
    String::from_utf8(body).ok()
}

fn write_frame(s: &mut TcpStream, sequence: u32, plain: serde_json::Value) {
    let body = serde_json::json!({
        "message": {"plain": {"_0": plain}},
        "originatedBy": "device",
        "sequenceNumber": sequence
    })
    .to_string();
    let mut frame = b"RPPairing".to_vec();
    frame.extend_from_slice(&(body.len() as u16).to_be_bytes());
    frame.extend_from_slice(body.as_bytes());
    s.write_all(&frame).unwrap();
}

fn pairing_data(tlv: &[u8]) -> serde_json::Value {
    serde_json::json!({"event": {"_0": {"pairingData": {"_0": {
        "data": base64::engine::general_purpose::STANDARD.encode(tlv),
        "kind": "verifyManualPairing"
    }}}}})
}

/// A pairing service that doesn't know the host's pairing file: it answers the
/// handshake and the first pair-verify message as the iPhone does, and the
/// second with an error. Hangs up at the first message after that which starts
/// a new pairing, or when the host does. The thread returns what the host sent
/// after the refusal.
fn refusing_service() -> (u16, JoinHandle<Vec<String>>) {
    let listener = TcpListener::bind((Ipv4Addr::LOCALHOST, 0)).unwrap();
    let port = listener.local_addr().unwrap().port();
    let served = std::thread::spawn(move || {
        let (mut s, _) = listener.accept().unwrap();
        read_frame(&mut s).expect("handshake");
        write_frame(
            &mut s,
            0,
            serde_json::json!({"response": {"_1": {"handshake": {"_0": {
                "deviceOptions": {"allowsPairSetup": true},
                "peerDeviceInfo": {"name": "Test iPhone"},
                "wireProtocolVersion": 26
            }}}}}),
        );

        read_frame(&mut s).expect("pair-verify, first message");
        let mut tlv = vec![TLV_STATE, 1, 2, TLV_PUBLIC_KEY, 32];
        tlv.extend_from_slice(&[9u8; 32]);
        write_frame(&mut s, 1, pairing_data(&tlv));

        read_frame(&mut s).expect("pair-verify, second message");
        write_frame(&mut s, 2, pairing_data(&[TLV_STATE, 1, 4, TLV_ERROR, 1, 2]));

        let mut after = Vec::new();
        while let Some(message) = read_frame(&mut s) {
            let pairs = message.contains("setupManualPairing");
            after.push(message);
            if pairs {
                break;
            }
        }
        after
    });
    (port, served)
}

struct Dial {
    kind: TunnelFailureKind,
    /// The error's message, `None` when the dial succeeded.
    error: Option<String>,
}

fn dial(port: u16, pin_callback: Option<extern "C" fn(*mut c_void) -> *const c_char>) -> Dial {
    let mut addr: libc::sockaddr_in = unsafe { std::mem::zeroed() };
    addr.sin_family = libc::AF_INET as libc::sa_family_t;
    addr.sin_port = port.to_be();
    addr.sin_addr.s_addr = u32::from(Ipv4Addr::LOCALHOST).to_be();

    let file = Box::into_raw(Box::new(RpPairingFileHandle(RpPairingFile::generate(
        "pair-verify test",
    ))));
    let mut kind = TunnelFailureKind::TunnelFailureNone;
    let mut adapter = null_mut();
    let mut handshake = null_mut();
    let err = unsafe {
        tunnel_create_rppairing_multihost(
            &addr as *const libc::sockaddr_in as *const idevice_sockaddr,
            std::mem::size_of::<libc::sockaddr_in>() as idevice_socklen_t,
            c"pair-verify test".as_ptr(),
            file,
            pin_callback,
            null_mut(),
            null(),
            0,
            &mut kind,
            &mut adapter,
            &mut handshake,
        )
    };
    drop(unsafe { Box::from_raw(file) });
    let error = (!err.is_null()).then(|| {
        let message = unsafe { CStr::from_ptr((*err).message) }
            .to_string_lossy()
            .into_owned();
        unsafe { idevice_ffi::idevice_error_free(err) };
        message
    });
    Dial { kind, error }
}

extern "C" fn pin(_context: *mut c_void) -> *const c_char {
    c"000000".as_ptr()
}

#[test]
fn refused_file_without_pin_callback_is_an_error_not_a_new_pairing() {
    let (port, served) = refusing_service();
    let dial = dial(port, None);
    let after = served.join().unwrap();

    assert_eq!(dial.kind, TunnelFailureKind::TunnelFailurePairVerify);
    let error = dial.error.expect("the dial fails");
    assert!(error.contains("PairVerifyFailed"), "{error}");
    assert!(
        after.iter().all(|m| !m.contains("setupManualPairing")),
        "{after:?}"
    );
    assert!(after.iter().any(|m| m.contains("pairVerifyFailed")), "{after:?}");
}

#[test]
fn refused_file_with_pin_callback_starts_a_new_pairing() {
    let (port, served) = refusing_service();
    let dial = dial(port, Some(pin));
    let after = served.join().unwrap();

    assert!(
        after.iter().any(|m| m.contains("setupManualPairing")),
        "{after:?}"
    );
    // The stand-in hangs up on the pairing, which fails the dial like a
    // refused file.
    assert_eq!(dial.kind, TunnelFailureKind::TunnelFailurePairVerify);
    assert!(dial.error.is_some());
}
