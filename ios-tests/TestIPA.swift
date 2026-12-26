import Foundation

/// An IPA as far as IPALibrary reads one: a zip holding only
/// `Payload/App.app/Info.plist` and, when `code` is given, the app's
/// executable.
enum TestIPA {
    static func make(_ plist: [String: Any], code: String? = nil, named fileName: String, in dir: URL) throws -> URL {
        var files = [("Payload/App.app/Info.plist",
                      try PropertyListSerialization.data(fromPropertyList: plist, format: .xml, options: 0))]
        if let code { files.append(("Payload/App.app/App", Data(code.utf8))) }
        let url = dir.appendingPathComponent(fileName)
        try storedZip(files).write(to: url)
        return url
    }
}
