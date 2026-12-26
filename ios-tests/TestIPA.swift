import Foundation

/// An IPA as far as IPALibrary reads one: a zip holding only
/// `Payload/App.app/Info.plist` and, when `code` is given, the app's
/// executable, both stored.
enum TestIPA {
    static func make(_ plist: [String: Any], code: String? = nil, named fileName: String, in dir: URL) throws -> URL {
        var files = [("Payload/App.app/Info.plist",
                      try PropertyListSerialization.data(fromPropertyList: plist, format: .xml, options: 0))]
        if let code { files.append(("Payload/App.app/App", Data(code.utf8))) }
        var archive = Data(), directory = Data()
        func put16(_ value: Int, _ to: inout Data) {
            withUnsafeBytes(of: UInt16(value).littleEndian) { to.append(contentsOf: $0) }
        }
        func put32(_ value: Int, _ to: inout Data) {
            withUnsafeBytes(of: UInt32(value).littleEndian) { to.append(contentsOf: $0) }
        }
        for (path, contents) in files {
            let name = Data(path.utf8), checksum = Int(crc32(contents)), offset = archive.count
            // Local header: version, flags, method (stored), time, date, CRC, sizes, name length, extra length.
            put32(0x0403_4B50, &archive)
            for value in [20, 0, 0, 0, 0] { put16(value, &archive) }
            for value in [checksum, contents.count, contents.count] { put32(value, &archive) }
            put16(name.count, &archive); put16(0, &archive)
            archive.append(name); archive.append(contents)
            // Central directory: as above, after "made by"; then comment, disk,
            // attributes and the local header's offset.
            put32(0x0201_4B50, &directory)
            for value in [20, 20, 0, 0, 0, 0] { put16(value, &directory) }
            for value in [checksum, contents.count, contents.count] { put32(value, &directory) }
            for value in [name.count, 0, 0, 0, 0] { put16(value, &directory) }
            put32(0, &directory); put32(offset, &directory)
            directory.append(name)
        }
        let start = archive.count
        archive.append(directory)
        // End of central directory.
        put32(0x0605_4B50, &archive)
        for value in [0, 0, files.count, files.count] { put16(value, &archive) }
        put32(directory.count, &archive); put32(start, &archive); put16(0, &archive)
        let url = dir.appendingPathComponent(fileName)
        try archive.write(to: url)
        return url
    }

    private static func crc32(_ data: Data) -> UInt32 {
        ~data.reduce(~UInt32(0)) { crc, byte in
            (0..<8).reduce(crc ^ UInt32(byte)) { value, _ in
                value & 1 == 1 ? (value >> 1) ^ 0xEDB8_8320 : value >> 1
            }
        }
    }
}
