use apple_codesign_quick::ProvisioningProfile;
use hex::ToHex;
use rcgen::{CertificateParams, DistinguishedName, DnType, KeyPair, PKCS_RSA_SHA256};
use rootcause::{option_ext::OptionExt, prelude::*};
use rsa::{
    RsaPrivateKey,
    pkcs1::EncodeRsaPublicKey,
    pkcs8::{DecodePrivateKey, EncodePrivateKey, LineEnding},
};

use sha1::Sha1;
use sha2::{Digest, Sha256};
use std::time::SystemTime;
use tracing::{error, info, warn};
use x509_cert::{
    Certificate,
    der::{Decode, Encode},
};

use crate::{
    SideloadError,
    dev::{
        certificates::{CertificatesApi, DevelopmentCertificate},
        developer_session::DeveloperSession,
        teams::DeveloperTeam,
    },
    sideload::builder::MaxCertsBehavior,
    util::storage::SideloadingStorage,
};

/// Apple's root and the WWDR G3 intermediate that issues development
/// certificates, for the chain sent with each signature (upstream cc9fa9c).
pub const APPLE_ROOT: &[u8] = include_bytes!("../auth/apple_root.der");
pub const APPLE_WWDR_G3_CERTIFICATE_DER: &[u8] = include_bytes!("../assets/AppleWWDRCAG3.cer");

pub struct CertificateIdentity {
    pub machine_id: String,
    pub machine_name: String,
    pub private_key: RsaPrivateKey,
    pub certificate: Certificate,
}

impl CertificateIdentity {
    // This implementation was mostly borrowed from Impactor (https://github.com/khcrysalis/Impactor/blob/main/crates/plume_core/src/utils/certificate.rs)
    /// Exports the certificate and private key as a PKCS#12 archive
    /// If you plan to import into SideStore/AltStore, use the machine id as the password
    pub async fn as_p12(&self, password: &str) -> Result<Vec<u8>, Report> {
        let cert_der = self.certificate.to_der()?;
        let cert_der_len = cert_der.len();
        let key_der = self.private_key.to_pkcs8_der()?.as_bytes().to_vec();
        let key_der_len = key_der.len();

        let cert = p12_keystore::Certificate::from_der(&cert_der)
            .map_err(|e| report!("Failed to parse certificate: {:?}", e))?;
        let cert_subject = cert.subject().to_string();
        let cert_issuer = cert.issuer().to_string();

        let local_key_id = {
            let mut hasher = Sha1::new();
            hasher.update(&key_der);
            let hash = hasher.finalize();
            hash[..8].to_vec()
        };

        let key_chain = p12_keystore::PrivateKeyChain::new(
            local_key_id,
            p12_keystore::PrivateKey::from_der(&key_der)?,
            vec![cert],
        );

        let mut keystore = p12_keystore::KeyStore::new();
        keystore.add_entry(
            "isideload",
            p12_keystore::KeyStoreEntry::PrivateKeyChain(key_chain),
        );

        let writer = keystore.writer(password);
        match writer.write() {
            Ok(p12) => Ok(p12),
            Err(e) => {
                let subject_codepoints = cert_subject
                    .chars()
                    .map(|c| format!("U+{:04X}", c as u32))
                    .collect::<Vec<_>>()
                    .join(" ");
                let has_non_bmp_subject_chars = cert_subject.chars().any(|c| (c as u32) > 0xFFFF);

                error!(
                    cert_subject = %cert_subject,
                    cert_issuer = %cert_issuer,
                    cert_subject_codepoints = %subject_codepoints,
                    has_non_bmp_subject_chars,
                    cert_der_len,
                    key_der_len,
                    password_char_len = password.chars().count(),
                    "Failed to write PKCS#12 archive"
                );

                let err = format!("Failed to write PKCS#12 archive: {:?}", e);
                Err(e).context(err)?
            }
        }
    }

    pub fn get_serial_number(&self) -> String {
        let serial: String = self
            .certificate
            .tbs_certificate
            .serial_number
            .as_bytes()
            .encode_hex::<String>();
        serial.trim_start_matches('0').to_string().to_uppercase()
    }

    pub async fn retrieve(
        machine_name: &str,
        apple_email: &str,
        developer_session: &mut DeveloperSession,
        team: &DeveloperTeam,
        storage: &dyn SideloadingStorage,
        max_certs_behavior: &MaxCertsBehavior,
    ) -> Result<Self, Report> {
        let pr = Self::retrieve_private_key(apple_email, storage).await?;

        let found = Self::find_matching(&pr, developer_session, team).await;
        if let Ok(Some((cert, x509_cert))) = found {
            info!(
                "Found matching certificate ({}, serial number {}, until {})",
                cert.machine_name.as_deref().unwrap_or("no machine name"),
                cert.serial_number.as_deref().unwrap_or("unknown"),
                x509_cert.tbs_certificate.validity.not_after
            );
            return Ok(Self {
                machine_id: cert.machine_id.clone().unwrap_or_default(),
                machine_name: cert.machine_name.clone().unwrap_or_default(),
                certificate: x509_cert,
                private_key: pr,
            });
        }

        if let Err(e) = found {
            error!("Failed to check for matching certificate: {:?}", e);
        }
        info!("Requesting new certificate");
        let (cert, x509_cert) = Self::request_certificate(
            &pr,
            machine_name.to_string(),
            developer_session,
            team,
            max_certs_behavior,
        )
        .await?;

        info!("Successfully obtained certificate");

        Ok(Self {
            machine_id: cert.machine_id.clone().unwrap_or_default(),
            machine_name: cert.machine_name.clone().unwrap_or_default(),
            certificate: x509_cert,
            private_key: pr,
        })
    }

    /// Like [`Self::retrieve`], but never asks Apple for a new certificate:
    /// returns `Ok(None)` when the portal holds none matching this private key.
    /// Reading the identity must not be able to trigger the revoke-and-replace
    /// that minting a certificate implies on a free account.
    pub async fn retrieve_existing(
        apple_email: &str,
        developer_session: &mut DeveloperSession,
        team: &DeveloperTeam,
        storage: &dyn SideloadingStorage,
    ) -> Result<Option<Self>, Report> {
        let pr = Self::retrieve_private_key(apple_email, storage).await?;

        match Self::find_matching(&pr, developer_session, team).await {
            Ok(Some((cert, x509_cert))) => Ok(Some(Self {
                machine_id: cert.machine_id.clone().unwrap_or_default(),
                machine_name: cert.machine_name.clone().unwrap_or_default(),
                certificate: x509_cert,
                private_key: pr,
            })),
            Ok(None) => Ok(None),
            // Matched `retrieve`'s handling: a lookup failure is indistinguishable
            // from a miss here, and neither is worth failing the caller over.
            Err(e) => {
                error!("Failed to check for matching certificate: {:?}", e);
                Ok(None)
            }
        }
    }

    /// The certificates that sit between this identity's certificate and
    /// Apple's root, root last, for the signature's CMS. Taken from the
    /// profile's own CMS and the bundled WWDR G3 and root (upstream cc9fa9c).
    pub fn profile_to_certificate_chain(
        &self,
        profile: &ProvisioningProfile,
    ) -> Result<Vec<Certificate>, Report> {
        let mut certificate_candidates = Vec::new();

        for certificate_der in profile.certificate_chain_der() {
            let certificate = Certificate::from_der(certificate_der.as_ref())
                .context("failed to decode chain certificate")?;
            if !certificate_candidates.contains(&certificate) {
                certificate_candidates.push(certificate);
            }
        }

        for (name, certificate_der) in [
            ("Apple WWDR G3", APPLE_WWDR_G3_CERTIFICATE_DER),
            ("Apple Root CA", APPLE_ROOT),
        ] {
            let certificate = Certificate::from_der(certificate_der)
                .context(format!("failed to decode bundled {name} certificate"))?;
            if !certificate_candidates.contains(&certificate) {
                certificate_candidates.push(certificate);
            }
        }

        self.certificate_chain_for_signer(&certificate_candidates)
    }

    fn certificate_chain_for_signer(
        &self,
        certificate_candidates: &[Certificate],
    ) -> Result<Vec<Certificate>, Report> {
        if self.certificate.tbs_certificate.subject == self.certificate.tbs_certificate.issuer {
            return Ok(Vec::new());
        }

        let mut issuer = self.certificate.tbs_certificate.issuer.clone();
        let mut certificate_chain = Vec::new();

        loop {
            let certificate = certificate_candidates
                .iter()
                .find(|candidate| candidate.tbs_certificate.subject == issuer)
                .ok_or_else(|| {
                    report!(
                        "missing issuer certificate {issuer} for the code-signing certificate chain"
                    )
                })?
                .clone();

            if certificate_chain.contains(&certificate) {
                bail!("certificate chain contains a cycle");
            }

            let is_root = certificate.tbs_certificate.subject == certificate.tbs_certificate.issuer;
            issuer = certificate.tbs_certificate.issuer.clone();
            certificate_chain.push(certificate);

            if is_root {
                return Ok(certificate_chain);
            }
        }
    }

    async fn retrieve_private_key(
        apple_email: &str,
        storage: &dyn SideloadingStorage,
    ) -> Result<RsaPrivateKey, Report> {
        let mut hasher = Sha256::new();
        hasher.update(apple_email.as_bytes());
        let email_hash = hex::encode(hasher.finalize());

        let private_key = storage.retrieve_data(&format!("{}/key", email_hash))?;
        if let Some(priv_key) = private_key {
            info!("Using existing private key from storage");
            return Ok(RsaPrivateKey::from_pkcs8_der(&priv_key)?);
        }

        let mut rng = rand::thread_rng();
        let private_key = RsaPrivateKey::new(&mut rng, 2048)?;
        storage.store_data(
            &format!("{}/key", email_hash),
            private_key.to_pkcs8_der()?.as_bytes(),
        )?;

        Ok(private_key)
    }

    /// The team's certificate for `private_key`, whatever machine name it was
    /// requested under: a certificate SideStore made and handed over keeps
    /// SideStore's name, and only the key decides whether it can sign. One that
    /// has run out or that Apple lists as revoked is passed over, since iOS
    /// refuses the app then, and of several the one that lasts longest is taken.
    pub async fn find_matching(
        private_key: &RsaPrivateKey,
        developer_session: &mut DeveloperSession,
        team: &DeveloperTeam,
    ) -> Result<Option<(DevelopmentCertificate, Certificate)>, Report> {
        let certs = developer_session.list_ios_certs(team).await?;
        Self::best_match(private_key, &certs, SystemTime::now())
    }

    fn best_match(
        private_key: &RsaPrivateKey,
        certs: &[DevelopmentCertificate],
        now: SystemTime,
    ) -> Result<Option<(DevelopmentCertificate, Certificate)>, Report> {
        let public_key_der = private_key
            .to_public_key()
            .to_pkcs1_der()?
            .as_bytes()
            .to_vec();
        let mut best: Option<(DevelopmentCertificate, Certificate, SystemTime)> = None;
        for cert in certs
            .iter()
            .filter(|c| c.cert_content.is_some() && c.machine_id.is_some())
        {
            let x509_cert =
                Certificate::from_der(cert.cert_content.as_ref().ok_or_report()?.as_ref())?;

            let apple_public_key_der = x509_cert
                .tbs_certificate
                .subject_public_key_info
                .subject_public_key
                .as_bytes()
                .ok_or_report()?
                .to_vec();

            if public_key_der != apple_public_key_der {
                continue;
            }
            let serial = cert.serial_number.as_deref().unwrap_or("no serial number");
            let ends = x509_cert.tbs_certificate.validity.not_after.to_system_time();
            let status = cert.status.as_deref().unwrap_or_default().to_lowercase();
            if ends <= now {
                warn!("Certificate {serial} has this key but has run out: not signing with it");
                continue;
            }
            // Anything else Apple may say there counts as good: leaving out a
            // certificate that works would have the user revoke it.
            if status.contains("revoked") || status.contains("expired") {
                warn!("Certificate {serial} has this key but Apple lists it as {status}: not signing with it");
                continue;
            }
            if best.as_ref().is_none_or(|(_, _, until)| ends > *until) {
                best = Some((cert.clone(), x509_cert, ends));
            }
        }

        Ok(best.map(|(cert, x509_cert, _)| (cert, x509_cert)))
    }

    async fn request_certificate(
        private_key: &RsaPrivateKey,
        machine_name: String,
        developer_session: &mut DeveloperSession,
        team: &DeveloperTeam,
        max_certs_behavior: &MaxCertsBehavior,
    ) -> Result<(DevelopmentCertificate, Certificate), Report> {
        let csr = Self::build_csr(private_key).context("Failed to generate CSR")?;

        let mut i = 0;
        let mut existing_certs: Option<Vec<DevelopmentCertificate>> = None;

        while i < 4 {
            i += 1;

            let result = developer_session
                .submit_development_csr(team, csr.clone(), machine_name.clone(), None)
                .await;

            match result {
                Ok(request) => {
                    let apple_certs = developer_session.list_ios_certs(team).await?;

                    let apple_cert = apple_certs
                        .iter()
                        .find(|c| c.certificate_id == Some(request.cert_request_id.clone()))
                        .ok_or_else(|| {
                            report!("Failed to find certificate after submitting CSR")
                        })?;

                    let x509_cert = Certificate::from_der(
                        apple_cert
                            .cert_content
                            .as_ref()
                            .ok_or_else(|| report!("Certificate content missing"))?
                            .as_ref(),
                    )?;

                    return Ok((apple_cert.clone(), x509_cert));
                }
                Err(e) => {
                    let error = e
                        .iter_reports()
                        .find_map(|node| node.downcast_current_context::<SideloadError>());
                    if let Some(SideloadError::DeveloperError(code, _)) = error {
                        if *code == 7460 {
                            if existing_certs.is_none() {
                                existing_certs = Some(
                                    developer_session
                                        .list_ios_certs(team)
                                        .await?
                                        .iter()
                                        .filter(|c| c.serial_number.is_some())
                                        .cloned()
                                        .collect(),
                                );
                            }
                            Self::revoke_others(
                                developer_session,
                                team,
                                max_certs_behavior,
                                SideloadError::DeveloperError(
                                    *code,
                                    "Maximum number of certificates reached".to_string(),
                                ),
                                existing_certs.as_mut().ok_or_report()?,
                            )
                            .await?;
                        } else {
                            return Err(e);
                        }
                    }
                }
            };
        }

        Err(report!("Reached max attempts to request certificate"))
    }

    fn build_csr(private_key: &RsaPrivateKey) -> Result<String, Report> {
        let mut params = CertificateParams::new(vec![])?;
        let mut dn = DistinguishedName::new();

        dn.push(DnType::CountryName, "US");
        dn.push(DnType::StateOrProvinceName, "STATE");
        dn.push(DnType::LocalityName, "LOCAL");
        dn.push(DnType::OrganizationName, "ORGNIZATION");
        dn.push(DnType::CommonName, "CN");
        params.distinguished_name = dn;

        let subject_key = KeyPair::from_pkcs8_pem_and_sign_algo(
            &private_key.to_pkcs8_pem(LineEnding::LF)?,
            &PKCS_RSA_SHA256,
        )?;

        Ok(params.serialize_request(&subject_key)?.pem()?)
    }

    async fn revoke_others(
        developer_session: &mut DeveloperSession,
        team: &DeveloperTeam,
        max_certs_behavior: &MaxCertsBehavior,
        error: SideloadError,
        existing_certs: &mut Vec<DevelopmentCertificate>,
    ) -> Result<(), Report> {
        match max_certs_behavior {
            MaxCertsBehavior::Revoke => {
                if let Some(cert) = existing_certs.pop() {
                    info!(
                        "Revoking certificate with name: {:?} ({:?})",
                        cert.name, cert.machine_name
                    );
                    developer_session
                        .revoke_development_cert(team, &cert.serial_number.ok_or_report()?, None)
                        .await?;
                    Ok(())
                } else {
                    error!("No more certificates to revoke but still hitting max certs error");
                    Err(error.into())
                }
            }
            MaxCertsBehavior::Error => Err(error.into()),
            MaxCertsBehavior::Prompt(prompt_fn) => {
                let certs_to_revoke = prompt_fn(existing_certs);
                if certs_to_revoke.is_none() {
                    error!("User did not select any certificates to revoke");
                    return Err(error.into());
                }
                for serial in certs_to_revoke.ok_or_report()? {
                    info!("Revoking certificate with serial number: {}", serial);
                    developer_session
                        .revoke_development_cert(team, &serial, None)
                        .await?;
                    existing_certs.retain(|c| c.serial_number != Some(serial.clone()));
                }
                Ok(())
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::time::Duration;

    const DAY: u64 = 86_400;

    fn key() -> RsaPrivateKey {
        RsaPrivateKey::new(&mut rand::thread_rng(), 2048).unwrap()
    }

    /// What Apple lists for a certificate of `key` that runs out `ends` days
    /// after 1 January 2026.
    fn listed(key: &RsaPrivateKey, serial: &str, ends: u64, status: Option<&str>) -> DevelopmentCertificate {
        let pair = KeyPair::from_pkcs8_pem_and_sign_algo(
            &key.to_pkcs8_pem(LineEnding::LF).unwrap(),
            &PKCS_RSA_SHA256,
        )
        .unwrap();
        let mut params = CertificateParams::new(vec![]).unwrap();
        params.not_before = rcgen::date_time_ymd(2025, 1, 1);
        params.not_after = (start() + Duration::from_secs(ends * DAY)).into();
        let der = params.self_signed(&pair).unwrap().der().to_vec();
        DevelopmentCertificate {
            name: None,
            certificate_id: None,
            serial_number: Some(serial.into()),
            machine_id: Some("machine".into()),
            machine_name: None,
            cert_content: Some(plist::Data::new(der)),
            certificate_platform: None,
            certificate_type: None,
            status: status.map(Into::into),
            status_code: None,
            expiration_date: None,
        }
    }

    /// 1 January 2026.
    fn start() -> SystemTime {
        SystemTime::UNIX_EPOCH + Duration::from_secs(1_767_225_600)
    }

    fn picked(key: &RsaPrivateKey, certs: &[DevelopmentCertificate]) -> Option<String> {
        let now = start() + Duration::from_secs(10 * DAY);
        CertificateIdentity::best_match(key, certs, now)
            .unwrap()
            .and_then(|(cert, _)| cert.serial_number)
    }

    #[test]
    fn signs_with_the_certificate_of_its_key_that_lasts_longest() {
        let (own, other) = (key(), key());
        let certs = [
            listed(&other, "OTHER", 365, Some("Issued")),
            listed(&own, "OLDER", 100, Some("Issued")),
            listed(&own, "NEWER", 300, None),
            listed(&own, "OLD", 50, Some("Issued")),
        ];
        assert_eq!(picked(&own, &certs).as_deref(), Some("NEWER"));
        assert_eq!(picked(&other, &certs).as_deref(), Some("OTHER"));
        assert_eq!(picked(&key(), &certs), None);
    }

    #[test]
    fn passes_over_certificates_ios_would_refuse() {
        let own = key();
        let run_out = listed(&own, "RUN OUT", 5, Some("Issued"));
        let revoked = listed(&own, "REVOKED", 300, Some("Revoked"));
        let good = listed(&own, "GOOD", 20, Some("Issued"));
        assert_eq!(picked(&own, &[run_out.clone(), revoked.clone()]), None);
        assert_eq!(picked(&own, &[run_out, revoked, good]).as_deref(), Some("GOOD"));
        // A status this doesn't know is no reason to ask for another one.
        let unknown = listed(&own, "UNKNOWN", 20, Some("Something new"));
        assert_eq!(picked(&own, &[unknown]).as_deref(), Some("UNKNOWN"));
    }
}
