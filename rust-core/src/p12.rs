//! Reads the signing key out of the PKCS#12 archive SideStore exports with
//! `sidestore://certificate`, in either shape it can come in.
//!
//! SideStore sends the archive it keeps in its Keychain. One written by SideSign
//! (SideStore 0.6.4 and the nightlies) is CodeSignKit's `PKCS12Builder` output:
//! no encryption, no MAC, the key in a plain keyBag and no bag attributes. The
//! password SideStore sends with it isn't used. One kept from an AltSign build
//! is OpenSSL's: encrypted bags, a MAC, and a `localKeyId` tying the key to its
//! certificate. isideload's p12 reader opens the second but skips any key bag
//! without a `localKeyId`, so the first is walked here.
//!
//! The password SideStore sends isn't always the one an AltSign archive was
//! written with: AltSign's `ALTCertificate.p12Data()` writes it with the empty
//! password, while SideStore 0.5.x saved the certificate's machine identifier
//! next to it as the password, and that is the one SideStore 0.6.4 sends ("MAC
//! tag mismatch", #130). `signing_keys_trying` takes the passwords to fall back
//! on, as SideStore tries several on an archive of its own.

use der::{
    asn1::{AnyRef, OctetString},
    oid::ObjectIdentifier,
    Decode, Encode,
};
use p12_keystore::{
    EncryptionAlgorithm, KeyStore, KeyStoreEntry, MacAlgorithm, Pkcs12ImportPolicy, PrivateKeyChain,
};
use pkcs12::{
    cms::content_info::ContentInfo, AuthenticatedSafe, CertBag, Pfx, PKCS_12_CERT_BAG_OID,
    PKCS_12_KEY_BAG_OID, PKCS_12_X509_CERT_OID,
};
use rsa::{
    pkcs8::{DecodePrivateKey, EncodePrivateKey},
    RsaPrivateKey,
};
use sha2::{Digest, Sha256};

/// A password-protected PKCS#12 archive of `key` and its certificate, for
/// another app or computer to sign with: the Certificates page's export.
///
/// Triple-DES bags and a SHA-1 MAC, OpenSSL's `-legacy` shape: every importer
/// reads it, while the PBES2/AES-256 archive `KeyStore::writer` makes by
/// default is refused by some (Keychain on older macOS among them).
///
/// An empty `password` keeps that shape, keyed with the empty password (two
/// zero bytes, RFC 7292's encoding): OpenSSL, and so zsign and the signing
/// apps built on it such as Feather, and iOS's `SecPKCS12Import` open it
/// without a password. A Mac refuses it, as it refuses OpenSSL's own archives
/// without a password. An unencrypted archive (SideSign's shape) would be
/// worse: iOS refuses that too.
pub(crate) fn archive(
    cert_der: &[u8],
    key: &RsaPrivateKey,
    name: &str,
    password: &str,
) -> Result<Vec<u8>, String> {
    let cert = p12_keystore::Certificate::from_der(cert_der)
        .map_err(|e| format!("unreadable certificate: {e:?}"))?;
    let key_der = key.to_pkcs8_der().map_err(|e| format!("couldn't encode the key: {e}"))?;
    let key = p12_keystore::PrivateKey::from_der(key_der.as_bytes())
        .map_err(|e| format!("couldn't encode the key: {e:?}"))?;
    // Ties the key to its certificate; any value both bags share will do.
    let local_key_id = Sha256::digest(cert_der)[..20].to_vec();
    let mut store = KeyStore::new();
    store.add_entry(
        name,
        KeyStoreEntry::PrivateKeyChain(PrivateKeyChain::new(local_key_id, key, vec![cert])),
    );
    store
        .writer(password)
        .encryption_algorithm(EncryptionAlgorithm::PbeWithShaAnd3KeyTripleDesCbc)
        .mac_algorithm(MacAlgorithm::HmacSha1)
        .write()
        .map_err(|e| format!("couldn't write the PKCS#12 archive: {e:?}"))
}

/// PKCS#7 `data`, the content type of an unencrypted safe.
const DATA_OID: ObjectIdentifier = ObjectIdentifier::new_unwrap("1.2.840.113549.1.7.1");

/// A signing identity in a PKCS#12 archive: a private key, the certificate
/// that carries its public key, and the archive's other certificates (the
/// issuer some archives hold too).
pub(crate) struct ArchiveIdentity {
    pub key: RsaPrivateKey,
    pub certificate: Vec<u8>,
    pub others: Vec<Vec<u8>>,
}

/// Why `signing_identity` couldn't read an archive.
#[derive(Debug)]
pub(crate) enum IdentityError {
    /// Not a PKCS#12 archive, or one without a usable key and certificate.
    Unreadable(String),
    /// An encrypted archive that `password` doesn't open.
    Password(String),
}

/// The signing identity in `data`, opened with `password` if the archive is
/// encrypted: the first RSA private key whose certificate is in it too. Either
/// shape `signing_keys` reads: SideSign's unencrypted one, or an encrypted one
/// as OpenSSL, Keychain Access and Xcode write it (RC2, 3DES or AES).
pub(crate) fn signing_identity(data: &[u8], password: &str) -> Result<ArchiveIdentity, IdentityError> {
    let unreadable = IdentityError::Unreadable;
    let pfx = Pfx::from_der(data).map_err(|e| unreadable(format!("not a PKCS#12 archive: {e}")))?;
    let (mut keys, mut certs) = plain_contents(&pfx).map_err(unreadable)?;
    if keys.is_empty() {
        let store = KeyStore::from_pkcs12(data, password, Pkcs12ImportPolicy::Relaxed).map_err(|e| {
            IdentityError::Password(format!(
                "couldn't open the PKCS#12 archive (a wrong password reads the same): {e}"
            ))
        })?;
        for (_, entry) in store.entries() {
            match entry {
                KeyStoreEntry::PrivateKeyChain(chain) => {
                    if let Ok(key) = RsaPrivateKey::from_pkcs8_der(chain.key().as_der()) {
                        keys.push(key);
                    }
                    certs.extend(chain.certs().iter().map(|c| c.as_der().to_vec()));
                }
                KeyStoreEntry::Certificate(cert) => certs.push(cert.as_der().to_vec()),
                _ => {}
            }
        }
    }
    if keys.is_empty() {
        return Err(unreadable("the archive holds no RSA private key".into()));
    }
    for key in keys {
        if let Some(index) = certs.iter().position(|c| cert_holds_key(c, &key)) {
            let certificate = certs.remove(index);
            let mut others: Vec<Vec<u8>> = Vec::new();
            for cert in certs {
                if cert != certificate && !others.contains(&cert) {
                    others.push(cert);
                }
            }
            return Ok(ArchiveIdentity { key, certificate, others });
        }
    }
    Err(unreadable(if certs.is_empty() {
        "the archive holds no certificate, only a private key".into()
    } else {
        "none of the archive's certificates goes with its private key".into()
    }))
}

/// True when the certificate `cert_der` carries `key`'s public key.
pub(crate) fn cert_holds_key(cert_der: &[u8], key: &RsaPrivateKey) -> bool {
    use rsa::pkcs1::EncodeRsaPublicKey;
    let Ok(cert) = x509_cert::Certificate::from_der(cert_der) else { return false };
    let Ok(public) = key.to_public_key().to_pkcs1_der() else { return false };
    cert.tbs_certificate().subject_public_key_info().subject_public_key.as_bytes()
        == Some(public.as_bytes())
}

/// A private key found in the archive.
pub(crate) struct ArchiveKey {
    pub key: RsaPrivateKey,
    /// The serial number of the certificate stored with it, as the developer
    /// portal writes serials (hex, uppercase, no leading zeros); None when the
    /// archive pairs it with none.
    pub serial: Option<String>,
}

/// The RSA private keys in `data`, opened with `password` if the archive is
/// encrypted.
pub(crate) fn signing_keys(data: &[u8], password: &str) -> Result<Vec<ArchiveKey>, String> {
    let pfx = Pfx::from_der(data).map_err(|e| format!("not a PKCS#12 archive: {e}"))?;
    let mut keys = plain_keys(&pfx)?;
    if keys.is_empty() {
        keys = linked_keys(data, password)?;
    }
    if keys.is_empty() {
        return Err("the archive holds no RSA private key".into());
    }
    Ok(keys)
}

/// `signing_keys` with the first of `passwords` that opens the archive, and the
/// password that did. When none does, the error is the first password's.
pub(crate) fn signing_keys_trying<'a>(
    data: &[u8],
    passwords: impl IntoIterator<Item = &'a str>,
) -> Result<(Vec<ArchiveKey>, &'a str), String> {
    let mut first_error = None;
    for password in passwords {
        match signing_keys(data, password) {
            Ok(keys) => return Ok((keys, password)),
            Err(e) => {
                first_error.get_or_insert(e);
            }
        }
    }
    Err(first_error.unwrap_or_else(|| "no password to open the archive with".into()))
}

/// Keys in unencrypted key bags, as SideSign writes them. An encrypted safe or
/// a shrouded key bag is left for `linked_keys`.
fn plain_keys(pfx: &Pfx) -> Result<Vec<ArchiveKey>, String> {
    let (keys, certs) = plain_contents(pfx)?;
    let mut serials: Vec<String> = certs.iter().filter_map(|c| serial_text(c)).collect();
    // With no `localKeyId` to go by, the one certificate SideSign stores is
    // the key's.
    let serial = if keys.len() == 1 && serials.len() == 1 { serials.pop() } else { None };
    Ok(keys.into_iter().map(|key| ArchiveKey { key, serial: serial.clone() }).collect())
}

/// The RSA keys in unencrypted key bags, and the X.509 certificates in
/// unencrypted safes. An encrypted safe or a shrouded key bag is skipped.
fn plain_contents(pfx: &Pfx) -> Result<(Vec<RsaPrivateKey>, Vec<Vec<u8>>), String> {
    let bad = |e: der::Error| format!("unreadable PKCS#12 archive: {e}");
    if pfx.auth_safe.content_type != DATA_OID {
        return Ok((Vec::new(), Vec::new()));
    }
    let safes = AuthenticatedSafe::from_der(octets(&pfx.auth_safe).map_err(bad)?.as_bytes())
        .map_err(bad)?;

    let mut keys = Vec::new();
    let mut certs = Vec::new();
    for safe in safes.iter().filter(|s| s.content_type == DATA_OID) {
        let bags = pkcs12::safe_bag::SafeContents::from_der(octets(safe).map_err(bad)?.as_bytes())
            .map_err(bad)?;
        for bag in bags {
            // `bag_value` is the whole `[0] EXPLICIT` field; its content is the
            // bag's own encoding.
            let inner = AnyRef::from_der(&bag.bag_value).map_err(bad)?.value();
            if bag.bag_id == PKCS_12_KEY_BAG_OID {
                // A key that isn't RSA can't be isideload's, so it's skipped.
                if let Ok(key) = RsaPrivateKey::from_pkcs8_der(inner) {
                    keys.push(key);
                }
            } else if bag.bag_id == PKCS_12_CERT_BAG_OID {
                let cert = CertBag::from_der(inner).map_err(bad)?;
                if cert.cert_id == PKCS_12_X509_CERT_OID {
                    certs.push(cert.cert_value.as_bytes().to_vec());
                }
            }
        }
    }
    Ok((keys, certs))
}

/// Keys tied to their certificate by `localKeyId`, as OpenSSL writes them.
fn linked_keys(data: &[u8], password: &str) -> Result<Vec<ArchiveKey>, String> {
    let store = KeyStore::from_pkcs12(data, password, Pkcs12ImportPolicy::Relaxed).map_err(|e| {
        format!("couldn't open the PKCS#12 archive (a wrong password reads the same): {e}")
    })?;
    Ok(store
        .entries()
        .filter_map(|(_, entry)| match entry {
            KeyStoreEntry::PrivateKeyChain(chain) => Some(chain),
            _ => None,
        })
        .filter_map(|chain| {
            let key = RsaPrivateKey::from_pkcs8_der(chain.key().as_der()).ok()?;
            let serial = chain.certs().first().and_then(|c| serial_text(c.as_der()));
            Some(ArchiveKey { key, serial })
        })
        .collect())
}

/// The bytes of a `data` content info's OCTET STRING.
fn octets(info: &ContentInfo) -> der::Result<OctetString> {
    OctetString::from_der(&info.content.to_der()?)
}

/// A certificate's serial number the way the developer portal lists it, as
/// isideload's `CertificateIdentity::get_serial_number` writes it.
fn serial_text(cert_der: &[u8]) -> Option<String> {
    let cert = x509_cert::Certificate::from_der(cert_der).ok()?;
    let serial = hex::encode_upper(cert.tbs_certificate().serial_number().as_bytes());
    Some(serial.trim_start_matches('0').to_string())
}

#[cfg(test)]
mod tests {
    use super::*;
    use rsa::pkcs1::EncodeRsaPublicKey;

    // One RSA-2048 key and a self-signed certificate (serial 5A3C9F01D2E4B6A8)
    // made for these tests with LibreSSL 3.3.6.
    const KEY_PKCS8: &[u8] = include_bytes!("../testdata/p12/key.pk8");
    const SERIAL: &str = "5A3C9F01D2E4B6A8";
    /// What SideStore sends: CodeSignKit's `PKCS12Builder.build` (at
    /// d0c67710, SideSign's pin) run on the Mac, given the password SERIAL.
    const SIDESIGN: &[u8] = include_bytes!("../testdata/p12/sidesign.p12");
    /// What an AltSign build kept: `openssl pkcs12 -export` with LibreSSL's
    /// defaults (RC2-40 certificate bag, 3DES key bag, SHA-1 MAC), password
    /// SERIAL.
    const OPENSSL: &[u8] = include_bytes!("../testdata/p12/openssl.p12");
    /// What AltSign's `ALTCertificate.p12Data()` writes, `PKCS12_create` with
    /// the empty password: `openssl pkcs12 -export -passout pass:` with
    /// LibreSSL's defaults.
    const ALTSIGN: &[u8] = include_bytes!("../testdata/p12/altsign.p12");

    fn expected_key() -> RsaPrivateKey {
        RsaPrivateKey::from_pkcs8_der(KEY_PKCS8).unwrap()
    }

    fn assert_the_key(keys: &[ArchiveKey]) {
        assert_eq!(keys.len(), 1);
        assert_eq!(keys[0].key.to_public_key(), expected_key().to_public_key());
        assert_eq!(keys[0].serial.as_deref(), Some(SERIAL));
    }

    #[test]
    fn reads_sidesigns_unencrypted_archive_whatever_the_password() {
        for password in [SERIAL, "", "not it"] {
            assert_the_key(&signing_keys(SIDESIGN, password).unwrap());
        }
    }

    #[test]
    fn reads_an_openssl_archive_with_its_password() {
        assert_the_key(&signing_keys(OPENSSL, SERIAL).unwrap());
        assert!(signing_keys(OPENSSL, "wrong").is_err());
    }

    /// #130: SideStore 0.6.4 sends a certificate kept from SideStore 0.5.x
    /// with its machine identifier as the password, which fails the MAC; the
    /// empty password opens it.
    #[test]
    fn falls_back_on_the_empty_password_for_an_altsign_archive() {
        let machine_id = "3A1F2C4B-5D6E-4F70-8192-A3B4C5D6E7F8";
        assert!(signing_keys(ALTSIGN, machine_id).err().unwrap().contains("MAC"));

        let (keys, password) = signing_keys_trying(ALTSIGN, [machine_id, ""]).unwrap();
        assert_the_key(&keys);
        assert_eq!(password, "");
    }

    #[test]
    fn tries_the_passwords_in_turn_and_reports_the_first_failure() {
        let (keys, password) = signing_keys_trying(OPENSSL, ["wrong", "", SERIAL, "unused"]).unwrap();
        assert_the_key(&keys);
        assert_eq!(password, SERIAL);

        let first = signing_keys(OPENSSL, "wrong").err().unwrap();
        assert_eq!(signing_keys_trying(OPENSSL, ["wrong", "", "also wrong"]).err().unwrap(), first);
        assert!(signing_keys_trying(OPENSSL, []).is_err());
        // An archive that needs no password opens with the first one tried.
        assert_eq!(signing_keys_trying(SIDESIGN, ["sent", ""]).unwrap().1, "sent");
    }

    /// The archive SideInstaller itself hands SideStore in `Account.sideconf`
    /// (isideload's `as_p12`: PBES2/AES-256, SHA-256 MAC), in case SideStore
    /// still holds that one as it was imported.
    #[test]
    fn reads_the_archive_sideinstaller_hands_over() {
        let cert = p12_keystore::Certificate::from_der(&include_bytes!("../testdata/p12/cert.der")[..])
            .unwrap();
        let chain = p12_keystore::PrivateKeyChain::new(
            vec![1u8; 8],
            p12_keystore::PrivateKey::from_der(KEY_PKCS8).unwrap(),
            vec![cert],
        );
        let mut store = KeyStore::new();
        store.add_entry("isideload", KeyStoreEntry::PrivateKeyChain(chain));
        let p12 = store.writer("machine-id").write().unwrap();

        assert_the_key(&signing_keys(&p12, "machine-id").unwrap());
    }

    #[test]
    fn exports_an_archive_that_reads_back_with_its_password_only() {
        let cert_der = include_bytes!("../testdata/p12/cert.der");
        let p12 = archive(cert_der, &expected_key(), "iOS Development: someone", "s3cret").unwrap();

        assert_the_key(&signing_keys(&p12, "s3cret").unwrap());
        assert!(signing_keys(&p12, "wrong").is_err());
        // The certificate goes with it, encrypted like the key.
        let store = KeyStore::from_pkcs12(&p12, "s3cret", Pkcs12ImportPolicy::Strict).unwrap();
        let (_, chain) = store.private_key_chain().unwrap();
        assert_eq!(chain.certs().len(), 1);
        assert_eq!(chain.certs()[0].as_der(), &cert_der[..]);
    }

    /// Without a password the archive keeps its encryption and MAC, keyed
    /// with the empty password, so any other password fails its MAC.
    #[test]
    fn exports_an_archive_without_a_password() {
        let cert_der = include_bytes!("../testdata/p12/cert.der");
        let p12 = archive(cert_der, &expected_key(), "iOS Development: someone", "").unwrap();

        assert_the_key(&signing_keys(&p12, "").unwrap());
        assert!(signing_keys(&p12, "s3cret").is_err());
    }

    #[test]
    fn refuses_what_isnt_an_archive() {
        assert!(signing_keys(b"not a p12", "").is_err());
        // A PKCS#1 public key: valid DER, wrong shape.
        let der = expected_key().to_public_key().to_pkcs1_der().unwrap();
        assert!(signing_keys(der.as_bytes(), "").is_err());
    }
}
