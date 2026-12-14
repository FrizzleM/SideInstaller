//! Unpacking a tweak's `.deb` for the Customize sheet, which then copies its
//! libraries into the app being signed (`TweakInjector` in the app).
//!
//! A `.deb` is an `ar` archive of `debian-binary`, `control.tar.*` and
//! `data.tar.*`; only the files in `data.tar` matter here. Which compression
//! it uses depends on what built it: Theos and dpkg-deb have made gzip, xz,
//! lzma (the old "alone" format), bzip2 and zstd ones over the years.
//!
//! Only regular files and folders are unpacked. Links are skipped: a package's
//! links point at the jailbreak's own paths (`/var/jb/...`), which mean nothing
//! inside an app, and skipping them keeps every write inside `out_dir`.

use std::ffi::c_char;
use std::fs;
use std::io::{self, Cursor, Read};
use std::panic::{catch_unwind, AssertUnwindSafe};
use std::path::{Component, Path, PathBuf};

use crate::ffi_util::{cstr, req_str};

/// Unpacked files may add up to this much, so a broken or hostile package
/// can't fill the iPhone's storage.
const MAX_UNPACKED: u64 = 2 << 30;

/// Unpack the files in the `.deb` at `deb_path` into `out_dir`, which is
/// created. Returns 0, or 1 with `*out_error` set.
///
/// # Safety
/// The paths must be valid NUL-terminated strings; `out_error` a valid pointer.
pub unsafe fn extract_deb(
    deb_path: *const c_char,
    out_dir: *const c_char,
    out_error: *mut *mut c_char,
) -> i32 {
    let (Some(deb), Some(out)) = (
        req_str(deb_path).filter(|p| !p.is_empty()),
        req_str(out_dir).filter(|p| !p.is_empty()),
    ) else {
        *out_error = cstr("no package or folder given");
        return 2;
    };
    let result = catch_unwind(AssertUnwindSafe(|| {
        let bytes = fs::read(&deb).map_err(|e| format!("couldn't read it: {e}"))?;
        unpack(&bytes, Path::new(&out))
    }));
    match result {
        Ok(Ok(count)) => {
            tracing::info!("Unpacked {count} files from {deb}");
            0
        }
        Ok(Err(e)) => {
            *out_error = cstr(e);
            1
        }
        Err(_) => {
            *out_error = cstr("panic while unpacking the package");
            2
        }
    }
}

/// Unpacks the `data.tar` of the `.deb` in `deb` into `out`. Returns how many
/// files it wrote.
pub fn unpack(deb: &[u8], out: &Path) -> Result<usize, String> {
    let (name, data) = ar_members(deb)?
        .into_iter()
        .find(|(name, _)| name.starts_with("data.tar"))
        .ok_or("it has no data.tar, so it isn't a package of files")?;
    let tar = decompress(&name, data)?;
    fs::create_dir_all(out).map_err(|e| format!("couldn't make {}: {e}", out.display()))?;
    untar(&tar, out)
}

/// The members of an `ar` archive, by name. GNU names end in `/`; BSD ones
/// longer than 16 bytes are `#1/<length>` with the name ahead of the data.
fn ar_members(bytes: &[u8]) -> Result<Vec<(String, &[u8])>, String> {
    const MAGIC: &[u8] = b"!<arch>\n";
    if !bytes.starts_with(MAGIC) {
        return Err("it isn't a .deb (no ar archive inside)".into());
    }
    let mut members = Vec::new();
    let mut at = MAGIC.len();
    while at + 60 <= bytes.len() {
        let header = &bytes[at..at + 60];
        if &header[58..60] != b"`\n" {
            return Err("its archive is damaged".into());
        }
        let field = |range: std::ops::Range<usize>| String::from_utf8_lossy(&header[range]).trim().to_string();
        let size: usize = field(48..58)
            .parse()
            .map_err(|_| "its archive is damaged (a member has no size)".to_string())?;
        let start = at + 60;
        let end = start.checked_add(size).filter(|&e| e <= bytes.len()).ok_or("it's cut short")?;
        let mut name = field(0..16);
        let mut data = &bytes[start..end];
        if let Some(length) = name.strip_prefix("#1/").and_then(|n| n.parse::<usize>().ok()) {
            let length = length.min(data.len());
            name = String::from_utf8_lossy(&data[..length]).trim_end_matches('\0').to_string();
            data = &data[length..];
        }
        members.push((name.trim_end_matches('/').to_string(), data));
        // Members start on even offsets.
        at = end + (size & 1);
    }
    Ok(members)
}

/// `data` decompressed as its member name says.
fn decompress(name: &str, data: &[u8]) -> Result<Vec<u8>, String> {
    let fail = |kind: &str, e: &dyn std::fmt::Display| format!("couldn't decompress its {kind} data: {e}");
    let mut out = Vec::new();
    match name.rsplit('.').next().unwrap_or("") {
        "tar" => out.extend_from_slice(data),
        "gz" => {
            limited(flate2::read::MultiGzDecoder::new(data), &mut out).map_err(|e| fail("gzip", &e))?;
        }
        "xz" => {
            lzma_rs::xz_decompress(&mut io::BufReader::new(data), &mut LimitedWriter(&mut out))
                .map_err(|e| fail("xz", &e))?;
        }
        "lzma" => {
            lzma_rs::lzma_decompress(&mut io::BufReader::new(data), &mut LimitedWriter(&mut out))
                .map_err(|e| fail("lzma", &e))?;
        }
        "bz2" => {
            limited(bzip2::read::MultiBzDecoder::new(data), &mut out).map_err(|e| fail("bzip2", &e))?;
        }
        "zst" => {
            let decoder = ruzstd::decoding::StreamingDecoder::new(Cursor::new(data)).map_err(|e| fail("zstd", &e))?;
            limited(decoder, &mut out).map_err(|e| fail("zstd", &e))?;
        }
        other => return Err(format!("its data is compressed as .{other}, which SideInstaller can't read")),
    }
    Ok(out)
}

/// Reads all of `reader` into `out`, up to `MAX_UNPACKED`.
fn limited(reader: impl Read, out: &mut Vec<u8>) -> io::Result<()> {
    let read = reader.take(MAX_UNPACKED + 1).read_to_end(out)?;
    if read as u64 > MAX_UNPACKED {
        return Err(io::Error::other("it unpacks to more than 2 GB"));
    }
    Ok(())
}

/// A `Vec` that refuses to grow past `MAX_UNPACKED`, for lzma-rs, which writes
/// rather than reads.
struct LimitedWriter<'a>(&'a mut Vec<u8>);

impl io::Write for LimitedWriter<'_> {
    fn write(&mut self, buf: &[u8]) -> io::Result<usize> {
        if self.0.len() as u64 + buf.len() as u64 > MAX_UNPACKED {
            return Err(io::Error::other("it unpacks to more than 2 GB"));
        }
        self.0.extend_from_slice(buf);
        Ok(buf.len())
    }
    fn flush(&mut self) -> io::Result<()> {
        Ok(())
    }
}

/// Writes the regular files and folders in `tar` under `out`.
fn untar(tar: &[u8], out: &Path) -> Result<usize, String> {
    let mut archive = tar::Archive::new(tar);
    let mut count = 0;
    let entries = archive.entries().map_err(|e| format!("its file list is damaged: {e}"))?;
    for entry in entries {
        let mut entry = entry.map_err(|e| format!("its file list is damaged: {e}"))?;
        let kind = entry.header().entry_type();
        if !kind.is_file() && !kind.is_dir() {
            continue;
        }
        let path = entry.path().map_err(|e| format!("a file has a bad name: {e}"))?.into_owned();
        let Some(relative) = inside(&path) else { continue };
        // A package made on a Mac can carry its `._` metadata files, which a
        // signed app mustn't: its bundle would seal them as resources.
        if relative.file_name().and_then(|n| n.to_str()).is_some_and(|n| n.starts_with("._")) {
            continue;
        }
        let target = out.join(&relative);
        if kind.is_dir() {
            fs::create_dir_all(&target).map_err(|e| format!("couldn't make {}: {e}", relative.display()))?;
            continue;
        }
        if let Some(parent) = target.parent() {
            fs::create_dir_all(parent).map_err(|e| format!("couldn't make {}: {e}", relative.display()))?;
        }
        let mut file = fs::File::create(&target).map_err(|e| format!("couldn't write {}: {e}", relative.display()))?;
        io::copy(&mut entry, &mut file).map_err(|e| format!("couldn't write {}: {e}", relative.display()))?;
        count += 1;
    }
    Ok(count)
}

/// `path` without its leading `./` or `/`, or nil when it climbs out with `..`.
fn inside(path: &Path) -> Option<PathBuf> {
    let mut out = PathBuf::new();
    for component in path.components() {
        match component {
            Component::Normal(part) => out.push(part),
            Component::CurDir | Component::RootDir | Component::Prefix(_) => {}
            Component::ParentDir => return None,
        }
    }
    (!out.as_os_str().is_empty()).then_some(out)
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::io::Write;

    /// A tar of a tweak's usual files, with a link, a Mac `._` file and a
    /// `..` path that must not be written.
    fn sample_tar() -> Vec<u8> {
        let mut builder = tar::Builder::new(Vec::new());
        let mut add = |path: &str, body: &[u8]| {
            let mut header = tar::Header::new_gnu();
            header.set_size(body.len() as u64);
            header.set_mode(0o644);
            header.set_entry_type(tar::EntryType::Regular);
            header.set_cksum();
            builder.append_data(&mut header, path, body).unwrap();
        };
        add("./Library/MobileSubstrate/DynamicLibraries/Tweak.dylib", b"dylib");
        add("./Library/MobileSubstrate/DynamicLibraries/Tweak.plist", b"plist");
        add("./Library/MobileSubstrate/DynamicLibraries/._Tweak.dylib", b"appledouble");
        let mut link = tar::Header::new_gnu();
        link.set_entry_type(tar::EntryType::Symlink);
        link.set_size(0);
        builder.append_link(&mut link, "./usr/lib/link.dylib", "/etc/passwd").unwrap();
        let mut bytes = builder.into_inner().unwrap();
        // tar's builder refuses `..`, so write that header by hand.
        let mut header = tar::Header::new_old();
        header.as_old_mut().name[..9].copy_from_slice(b"../escape");
        header.set_size(1);
        header.set_entry_type(tar::EntryType::Regular);
        header.set_cksum();
        let end = bytes.len() - 1024; // before the two zero blocks
        let mut tail = header.as_bytes().to_vec();
        tail.extend_from_slice(&[b'x'; 512]);
        bytes.splice(end..end, tail);
        bytes
    }

    fn ar(members: &[(&str, &[u8])]) -> Vec<u8> {
        let mut out = b"!<arch>\n".to_vec();
        for (name, data) in members {
            out.extend_from_slice(format!("{:<16}{:<12}{:<6}{:<6}{:<8}{:<10}`\n", name, 0, 0, 0, 100644, data.len()).as_bytes());
            out.extend_from_slice(data);
            if data.len() % 2 == 1 {
                out.push(b'\n');
            }
        }
        out
    }

    fn check(data_name: &str, compressed: Vec<u8>) {
        let deb = ar(&[("debian-binary", b"2.0\n"), ("control.tar.gz", b"x"), (data_name, &compressed)]);
        let dir = std::env::temp_dir().join(format!("si-deb-{}-{}", std::process::id(), data_name));
        let _ = fs::remove_dir_all(&dir);
        assert_eq!(unpack(&deb, &dir).unwrap(), 2, "{data_name}");
        let dylib = dir.join("Library/MobileSubstrate/DynamicLibraries/Tweak.dylib");
        assert_eq!(fs::read(dylib).unwrap(), b"dylib");
        assert!(!dir.join("usr/lib/link.dylib").exists());
        assert!(!dir.join("Library/MobileSubstrate/DynamicLibraries/._Tweak.dylib").exists());
        assert!(!dir.parent().unwrap().join("escape").exists());
        fs::remove_dir_all(&dir).unwrap();
    }

    #[test]
    fn unpacks_each_compression() {
        let tar = sample_tar();
        check("data.tar", tar.clone());

        let mut gz = flate2::write::GzEncoder::new(Vec::new(), flate2::Compression::default());
        gz.write_all(&tar).unwrap();
        check("data.tar.gz", gz.finish().unwrap());

        let mut xz = Vec::new();
        lzma_rs::xz_compress(&mut Cursor::new(&tar), &mut xz).unwrap();
        check("data.tar.xz", xz);

        let mut lzma = Vec::new();
        lzma_rs::lzma_compress(&mut Cursor::new(&tar), &mut lzma).unwrap();
        check("data.tar.lzma", lzma);

        let mut bz = bzip2::write::BzEncoder::new(Vec::new(), bzip2::Compression::default());
        bz.write_all(&tar).unwrap();
        check("data.tar.bz2", bz.finish().unwrap());

        let zst = ruzstd::encoding::compress_to_vec(Cursor::new(&tar), ruzstd::encoding::CompressionLevel::Fastest);
        check("data.tar.zst", zst);
    }

    #[test]
    fn bsd_names_and_errors() {
        let mut out = b"!<arch>\n".to_vec();
        let name = b"data.tar.gz-long-bsd-name";
        let mut gz = flate2::write::GzEncoder::new(Vec::new(), flate2::Compression::default());
        gz.write_all(&sample_tar()).unwrap();
        let body = gz.finish().unwrap();
        let size = name.len() + body.len();
        out.extend_from_slice(format!("{:<16}{:<12}{:<6}{:<6}{:<8}{:<10}`\n", format!("#1/{}", name.len()), 0, 0, 0, 100644, size).as_bytes());
        out.extend_from_slice(name);
        out.extend_from_slice(&body);
        let members = ar_members(&out).unwrap();
        assert_eq!(members[0].0, "data.tar.gz-long-bsd-name");

        assert!(unpack(b"PK\x03\x04", Path::new("/nonexistent")).unwrap_err().contains("isn't a .deb"));
        let no_data = ar(&[("debian-binary", b"2.0\n")]);
        assert!(unpack(&no_data, Path::new("/nonexistent")).unwrap_err().contains("no data.tar"));
        let odd = ar(&[("data.tar.rar", b"x")]);
        assert!(unpack(&odd, Path::new("/nonexistent")).unwrap_err().contains(".rar"));
    }
}

#[cfg(test)]
mod real_package {
    /// `SI_TEST_DEB=/path/to/tweak.deb cargo test --lib deb::real_package -- --ignored`
    #[test]
    #[ignore = "needs SI_TEST_DEB"]
    fn unpacks_a_real_deb() {
        let path = std::env::var("SI_TEST_DEB").expect("SI_TEST_DEB");
        let out = std::env::temp_dir().join(format!("si-real-deb-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&out);
        let count = super::unpack(&std::fs::read(&path).unwrap(), &out).unwrap();
        println!("{count} files from {path} in {}", out.display());
        assert!(count > 0);
    }
}
