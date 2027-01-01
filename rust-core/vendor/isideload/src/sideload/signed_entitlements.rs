//! The entitlements a program was signed with, read from its old signature:
//! before an app is signed again, that's the one place an IPA says which app
//! groups the app shares its data through (`Application::app_groups`).
//!
//! Only the headers and the signature are read, never the whole program.

use std::fs::File;
use std::io::{Read, Seek, SeekFrom};
use std::path::Path;

use plist::Dictionary;

const FAT_MAGIC: u32 = 0xcafe_babe;
const MH_MAGIC: u32 = 0xfeed_face;
const MH_MAGIC_64: u32 = 0xfeed_facf;
const LC_CODE_SIGNATURE: u32 = 0x1d;
/// Set in the CPU type of 64-bit code.
const CPU_ARCH_ABI64: u32 = 0x0100_0000;
/// An Apple Watch's, 64-bit code with 32-bit addresses.
const CPU_TYPE_ARM64_32: u32 = 0x0200_000c;
const EMBEDDED_SIGNATURE: u32 = 0xfade_0cc0;
const EMBEDDED_ENTITLEMENTS: u32 = 0xfade_7171;

/// Bounds what a damaged header can have this read: real ones have a few
/// hundred load commands, and a signature takes about 1% of its program.
const MAX_COMMANDS: u32 = 4 << 20;
const MAX_SIGNATURE: u32 = 64 << 20;

/// What `executable` was signed with; None when it has no signature or no
/// entitlements, or can't be read. A universal one's first 64-bit part tells.
pub fn signed_entitlements(executable: &Path) -> Option<Dictionary> {
    let mut file = File::open(executable).ok()?;
    let start = program_offset(&mut file)?;
    entitlements_in(&signature(&mut file, start)?)
}

fn read_at(file: &mut File, offset: u64, length: usize) -> Option<Vec<u8>> {
    file.seek(SeekFrom::Start(offset)).ok()?;
    let mut bytes = vec![0; length];
    file.read_exact(&mut bytes).ok()?;
    Some(bytes)
}

fn be(bytes: &[u8], at: usize) -> Option<u32> {
    Some(u32::from_be_bytes(bytes.get(at..at.checked_add(4)?)?.try_into().ok()?))
}

fn le(bytes: &[u8], at: usize) -> Option<u32> {
    Some(u32::from_le_bytes(bytes.get(at..at.checked_add(4)?)?.try_into().ok()?))
}

/// Where the program is in its file: at its start, unless it's universal.
fn program_offset(file: &mut File) -> Option<u64> {
    let head = read_at(file, 0, 8)?;
    if be(&head, 0)? != FAT_MAGIC {
        return Some(0);
    }
    let count = be(&head, 4)?.min(64);
    let parts = read_at(file, 8, count as usize * 20)?;
    parts
        .chunks_exact(20)
        .find(|part| {
            be(part, 0).is_some_and(|cpu| cpu & CPU_ARCH_ABI64 != 0 || cpu == CPU_TYPE_ARM64_32)
        })
        .and_then(|part| be(part, 8))
        .map(u64::from)
}

/// The signature of the program at `start`.
fn signature(file: &mut File, start: u64) -> Option<Vec<u8>> {
    let head = read_at(file, start, 28)?;
    let header = match le(&head, 0)? {
        MH_MAGIC_64 => 32,
        MH_MAGIC => 28,
        _ => return None,
    };
    let (count, size) = (le(&head, 16)?, le(&head, 20)?);
    if size > MAX_COMMANDS {
        return None;
    }
    let commands = read_at(file, start + header, size as usize)?;
    let mut at = 0usize;
    for _ in 0..count {
        let (command, length) = (le(&commands, at)?, le(&commands, at + 4)? as usize);
        if command == LC_CODE_SIGNATURE {
            let (offset, size) = (le(&commands, at + 8)?, le(&commands, at + 12)?);
            if size > MAX_SIGNATURE {
                return None;
            }
            return read_at(file, start + u64::from(offset), size as usize);
        }
        if length < 8 {
            return None;
        }
        at = at.checked_add(length)?;
    }
    None
}

/// The entitlements among a signature's blobs.
fn entitlements_in(signature: &[u8]) -> Option<Dictionary> {
    if be(signature, 0)? != EMBEDDED_SIGNATURE {
        return None;
    }
    for index in 0..be(signature, 8)?.min(64) as usize {
        let at = be(signature, 12 + index * 8 + 4)? as usize;
        if be(signature, at) == Some(EMBEDDED_ENTITLEMENTS) {
            let length = be(signature, at + 4)? as usize;
            return plist::from_bytes(signature.get(at + 8..at.checked_add(length)?)?).ok();
        }
    }
    None
}

#[cfg(test)]
pub(crate) mod tests {
    use super::*;
    use crate::sideload::bundle::tests::TempDir;

    fn blob(magic: u32, body: &[u8]) -> Vec<u8> {
        let mut out = magic.to_be_bytes().to_vec();
        out.extend((body.len() as u32 + 8).to_be_bytes());
        out.extend(body);
        out
    }

    /// A 64-bit program that is nothing but its header and a signature with
    /// `entitlements` (an XML plist), after a blob of another kind.
    pub(crate) fn signed_program(entitlements: &str) -> Vec<u8> {
        let (first, second) = (blob(0xfade_0c02, b"not a real one"), blob(EMBEDDED_ENTITLEMENTS, entitlements.as_bytes()));
        let mut body = 2u32.to_be_bytes().to_vec();
        for (slot, at) in [(0u32, 28), (5, 28 + first.len())] {
            body.extend(slot.to_be_bytes());
            body.extend((at as u32).to_be_bytes());
        }
        body.extend(first);
        body.extend(second);
        let signature = blob(EMBEDDED_SIGNATURE, &body);

        let commands: Vec<u32> = vec![0x1b, 24, 1, 2, 3, 4, LC_CODE_SIGNATURE, 16, 32 + 40, signature.len() as u32];
        let mut out = Vec::new();
        for word in [MH_MAGIC_64, 0x0100_000c, 0, 2, 2, 40, 0, 0].iter().chain(&commands) {
            out.extend(word.to_le_bytes());
        }
        out.extend(signature);
        out
    }

    pub(crate) fn with_groups(groups: &[&str]) -> String {
        let listed: String = groups.iter().map(|g| format!("<string>{g}</string>")).collect();
        format!(
            "<?xml version=\"1.0\" encoding=\"UTF-8\"?><plist version=\"1.0\"><dict>\
             <key>com.apple.security.application-groups</key><array>{listed}</array></dict></plist>"
        )
    }

    fn read(program: &[u8]) -> Option<Dictionary> {
        let dir = TempDir::new();
        let path = dir.0.join("Program");
        std::fs::write(&path, program).unwrap();
        signed_entitlements(&path)
    }

    fn first_group(entitlements: Option<Dictionary>) -> Option<String> {
        let groups = entitlements?.get("com.apple.security.application-groups")?.as_array()?.clone();
        groups.first()?.as_string().map(str::to_string)
    }

    #[test]
    fn reads_what_a_program_was_signed_with() {
        let program = signed_program(&with_groups(&["group.com.example.app"]));
        assert_eq!(first_group(read(&program)).as_deref(), Some("group.com.example.app"));
    }

    #[test]
    fn reads_the_64_bit_part_of_a_universal_program() {
        let program = signed_program(&with_groups(&["group.com.example.app"]));
        let mut universal = Vec::new();
        for word in [FAT_MAGIC, 2, 12, 9, 64, 4, 2, 0x0100_000c, 0, 128, program.len() as u32, 2] {
            universal.extend(word.to_be_bytes());
        }
        universal.resize(128, 0);
        universal.extend(&program);
        assert_eq!(first_group(read(&universal)).as_deref(), Some("group.com.example.app"));
    }

    /// Unsigned, cut short, or not a program at all: nothing, never a panic.
    #[test]
    fn says_nothing_of_what_it_cannot_read() {
        let program = signed_program(&with_groups(&["group.com.example.app"]));
        for length in 0..program.len() {
            assert!(read(&program[..length]).is_none(), "{length} bytes");
        }
        assert!(read(b"#!/bin/sh\nexit 0\n and some more to fill a header").is_none());
        let mut unsigned = program.clone();
        unsigned[56] = 0x26;
        assert!(read(&unsigned).is_none());
        assert!(signed_entitlements(Path::new("/nonexistent/program")).is_none());
    }
}
