//! This host's side of pair-setup's SRP exchange, computed as Apple's CoreUtils
//! does.
//!
//! `SrpClient::process_reply` hashes the public keys as they are for the
//! scrambling parameter `u`, where CoreUtils pads them to the group's size, and
//! padded for the proof, where CoreUtils doesn't. Whenever one of them started
//! with a zero byte the right code was turned down as a wrong one: 1 pairing in
//! 128. Ours never does here; the device's may.

use idevice_srp::groups::G_3072;
use num_bigint::BigUint;
use rand::Rng as _;
use sha2::{Digest as _, Sha512};

const USERNAME: &[u8] = b"Pair-Setup";

pub(super) struct Controller {
    a: BigUint,
    public: Vec<u8>,
}

/// What both sides prove they know, and the key they settled on.
pub(super) struct Proofs {
    pub ours: [u8; 64],
    pub theirs: [u8; 64],
    pub key: [u8; 64],
}

fn hash(parts: &[&[u8]]) -> [u8; 64] {
    let mut d = Sha512::new();
    parts.iter().for_each(|part| d.update(part));
    d.finalize().into()
}

fn padded(number: &BigUint, length: usize) -> Vec<u8> {
    let bytes = number.to_bytes_be();
    let mut out = vec![0u8; length.saturating_sub(bytes.len())];
    out.extend(bytes);
    out
}

impl Controller {
    pub fn generate() -> Self {
        loop {
            let mut a = [0u8; 32];
            rand::rng().fill_bytes(&mut a);
            let controller = Self::with_private(&a);
            if controller.public.len() == 384 {
                return controller;
            }
        }
    }

    fn with_private(a: &[u8]) -> Self {
        let a = BigUint::from_bytes_be(a);
        let public = G_3072.g.modpow(&a, &G_3072.n).to_bytes_be();
        Self { a, public }
    }

    pub fn public_key(&self) -> &[u8] {
        &self.public
    }

    /// `None` for a public key of the device's that is a multiple of the prime,
    /// which would settle on the same key whatever the code.
    pub fn proofs(&self, code: &[u8], salt: &[u8], device_public: &[u8]) -> Option<Proofs> {
        let (n, g) = (&G_3072.n, &G_3072.g);
        let n_bytes = n.to_bytes_be();
        let b = BigUint::from_bytes_be(device_public);
        if &b % n == BigUint::default() {
            return None;
        }
        let number = |digest: [u8; 64]| BigUint::from_bytes_be(&digest);
        let a_public = BigUint::from_bytes_be(&self.public);
        let u = number(hash(&[&padded(&a_public, n_bytes.len()), &padded(&b, n_bytes.len())]));
        let k = number(hash(&[&n_bytes, &padded(g, n_bytes.len())]));
        let x = number(hash(&[salt, &hash(&[USERNAME, b":", code])]));

        // S = (B - k * g^x) ^ (a + u * x)
        let blinded = (k * g.modpow(&x, n)) % n;
        let secret = ((&b % n + n - blinded) % n).modpow(&(&self.a + u * x), n);
        let key = hash(&[&secret.to_bytes_be()]);

        let mut group = hash(&[&n_bytes]);
        for (byte, g) in group.iter_mut().zip(hash(&[&g.to_bytes_be()])) {
            *byte ^= g;
        }
        let ours = hash(&[&group, &hash(&[USERNAME]), salt, &self.public, &b.to_bytes_be(), &key]);
        let theirs = hash(&[&self.public, &ours, &key]);
        Some(Proofs { ours, theirs, key })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// One exchange, in hex: our private key, and what Apple's CoreUtils (macOS
    /// 27.3, a `CUPairingSession` setup server showing that code) sent. It took
    /// `ours` and answered with `theirs`.
    struct Exchange {
        code: &'static str,
        a: &'static str,
        salt: &'static str,
        b: &'static str,
        ours: &'static str,
        theirs: &'static str,
    }

    /// The second one's public key starts with a zero byte, which isn't sent.
    const EXCHANGES: [Exchange; 2] = [
        Exchange {
            code: "4071",
            a: "1d464de89df3fc4633b1948c81dc2746ff6ea3a98089211706ff7392d2f323e1",
            salt: "f95c16bbfc4d0747dbc81e0f58676b76",
            b: "4e20ae914e1f267c054ea1f52caa8ed13ac7377e09e8c263af26573514fb27f94c7bfbcaa6a9d356de268a76\
                7bdccb38919929db1a9dcf009fa2a241f117c0285bc91252e8c86772e888a73b8da4504b1a48f431d8c4b05c\
                6e4f7188bf44a2bf7b0c76ab29cb4960ed822568cc7701aa926c997f0e9a9d9a8ca42eefb655b50bf04e80be\
                d097ec9259fecf3dad8ffe749a9e2bc54ae80503c015cd04b01445121fc7bf1ff1df6d4d40a485fdea181730\
                7c3239f00fe71934d54f0c53901efe635db82165a728fc476a7653500f6fa60beda57d4d1dfa9dee1bc3d978\
                5a535fac84797d6d51bbc91130b62565f1c8187b13eafc9d898274bd1d7529002c8041adc5f4ef488ce52924\
                39130e12e0392f92bbfab9d787f8ffc3ec8d97243817d069fb2af374dca67386c89107cacebe3bdf15f6f737\
                eaac6b6dbf7e7d9ad21c0fa5371bcb89885d1fe673070342606e55be2f768bd3adc9698899c2551eb2d4920c\
                029be40a5778f4e10d5fe0215b1a699d136115353510183618e1ea2529951d6b",
            ours: "18a3f98dd92be4334e7af7a0a4ccc362784f64747fc8f12f624fde8fab27caed6a0f5c71019102d620c52281\
                4363868f39435df85f3cd74facac02ab77c2b41f",
            theirs: "a8826353438069b4f4a32400a72a33bab2bf03b66b7c189efcfe9c5c055332ab3dfb57b648383ab31ffae775\
                eb7b5c712468de10cb18af7133101c7cd2d6cdf0",
        },
        Exchange {
            code: "834217",
            a: "d65a338cc710e94ec5ce03a6439b0c8b1c7322b72ab4496464a2a81a7956526f",
            salt: "afa3d24ec160ff1c88a3b7cec96e1386",
            b: "767642f40a86f5b52a145560f0ae085c9572b357215f6ab99239aa64e196185c2544cca6f3f68a75518f43b9\
                8dd8c1636b4bf4cf03b191846585da459332c19a77acda664ed976933a4432e213c5519d327f6975e1c2c15a\
                87046416c185641141bf14f0c45f81f9324c790ae3acd9c49d818407714c90a2f60097b5aaad4d673ab5ba53\
                589cab8818815ed0692a065ec14e571dac0727cfc81f7ddad27234ceeb927cea813a37f6115d93173e0fc387\
                4a82841a1e4fe5e31b23ee6cb4d3df482a89fe64e28a23a48a18a24d020c50204a6e592406c4a949d18e5f98\
                8a4c64e9216284fd858ae25c9a204285f95930f947c662f106d45af47c9b568bce4519e30b21f711d45b626d\
                789050cc8c548520fa6549c9b6ca57093d7967d47449d797c9370e3d84ff2f186e3d3c4764a17b1491e3206c\
                9dc8e36e8f952b46e75e2efc936ae874ab7a9e960be57c526055e8a0d8496d542e5cd417c3da99f05a623f53\
                759fe751750b33f80489eb14ed6a7a67890c2bbf3366ece6d5cd2dc0de94cc",
            ours: "cbe427601f2fd0573d56fbe678396999a1a3695af4474c80661835999a933c1c7e2550052f64e67f4229f3f1\
                81f9bb55dc61cd42d25d397842eb98ccd8713f79",
            theirs: "1cb3de28e4c98d930a301f607a67673d445362f281bea60dde0396239b726d836a46b9b38a494b7919c488d2\
                95a7ba89d4fd495195ccb6b6afbf8f20e5fb6613",
        },
    ];

    fn bytes(hex: &str) -> Vec<u8> {
        (0..hex.len())
            .step_by(2)
            .map(|i| u8::from_str_radix(&hex[i..i + 2], 16).unwrap())
            .collect()
    }

    fn proofs(e: &Exchange, code: &str) -> Proofs {
        let controller = Controller::with_private(&bytes(e.a));
        controller.proofs(code.as_bytes(), &bytes(e.salt), &bytes(e.b)).unwrap()
    }

    #[test]
    fn apples_side_takes_the_right_code() {
        assert_eq!(EXCHANGES.each_ref().map(|e| bytes(e.b).len()), [384, 383]);
        for exchange in &EXCHANGES {
            let made = proofs(exchange, exchange.code);
            assert_eq!(made.ours[..], bytes(exchange.ours)[..]);
            assert_eq!(made.theirs[..], bytes(exchange.theirs)[..]);
            assert_ne!(proofs(exchange, "000000").ours[..], bytes(exchange.ours)[..]);
        }
    }

    #[test]
    fn a_public_key_that_is_a_multiple_of_the_prime_is_refused() {
        let controller = Controller::with_private(&[3]);
        for b in [vec![0u8; 384], G_3072.n.to_bytes_be()] {
            assert!(controller.proofs(b"123456", &[4], &b).is_none());
        }
    }

    #[test]
    fn our_public_key_fills_the_group() {
        assert_eq!(Controller::generate().public_key().len(), 384);
    }
}
