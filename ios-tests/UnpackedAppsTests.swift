import Foundation
import Testing
@testable import SideInstaller

/// The folders apps are unpacked into to be signed, the copies files arrive as,
/// and the iOS an IPA needs.
@Suite("Unpacked apps")
struct UnpackedAppsTests {

    private func ipa(_ info: [String: Any]) throws -> URL {
        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("UnpackedAppsTests-\(UUID().uuidString).ipa")
        let plist = try PropertyListSerialization.data(fromPropertyList: info, format: .xml, options: 0)
        try storedZip([("Payload/App.app/Info.plist", plist)]).write(to: url)
        return url
    }

    @Test("Only a folder the signer unpacked an app into is taken for one")
    func unpackFolders() {
        let temp = FileManager.default.temporaryDirectory
        let folder = temp.appendingPathComponent("7D4B_extracted")
        #expect(Engine.unpackFolder(of: folder.appendingPathComponent("Payload/App.app").path)?.path
                == folder.standardizedFileURL.path)
        // Another folder of the temporary one, and an app not in a Payload.
        #expect(Engine.unpackFolder(of: temp.appendingPathComponent("Copy/Payload/App.app").path) == nil)
        #expect(Engine.unpackFolder(of: folder.appendingPathComponent("App.app").path) == nil)
        // The same names anywhere else, where the user's own files are.
        let documents = URL.documentsDirectory.appendingPathComponent("7D4B_extracted/Payload/App.app")
        #expect(Engine.unpackFolder(of: documents.path) == nil)
        #expect(Engine.unpackFolder(of: URL.documentsDirectory.appendingPathComponent("App.ipa").path) == nil)
    }

    @Test("Two IPAs of one name are unpacked apart, each into a folder known as the signer's")
    func unpackedApart() throws {
        let fm = FileManager.default
        let file = try ipa(["CFBundleIdentifier": "com.example.app"])
        defer { try? fm.removeItem(at: file) }
        let apps = try ["com.example.one", "com.example.two"].map { try SelfResign.unpack(file, renamingTo: $0) }
        let folders = apps.compactMap { Engine.unpackFolder(of: $0.path) }
        defer { folders.forEach { try? fm.removeItem(at: $0) } }
        #expect(Set(folders).count == 2)
        #expect(apps.map { SelfResign.bundleID(ofAppAt: $0) } == ["com.example.one", "com.example.two"])
    }

    @Test("Once a file is taken in, only the copy iOS made of it is deleted")
    func arrivedCopies() throws {
        let fm = FileManager.default
        let name = "UnpackedAppsTests-\(UUID().uuidString).ipa"
        let inbox = URL.documentsDirectory.appendingPathComponent("Inbox")
        try fm.createDirectory(at: inbox, withIntermediateDirectories: true)
        let copies = [fm.temporaryDirectory, inbox].map { $0.appendingPathComponent(name) }
        // Opened in place: the user's own file.
        let original = URL.documentsDirectory.appendingPathComponent(name)
        defer { try? fm.removeItem(at: original) }
        for file in copies + [original] {
            try Data("ipa".utf8).write(to: file)
            Engine.discardInboxCopy(file)
        }
        #expect(copies.allSatisfy { !fm.fileExists(atPath: $0.path) })
        #expect(fm.fileExists(atPath: original.path))
    }

    @Test("The iOS an app needs is its Info.plist's, or what Customize sets instead")
    func minimumOS() throws {
        let fm = FileManager.default
        let file = try ipa(["CFBundleIdentifier": "com.example.app", "MinimumOSVersion": "99.0"])
        let store = IPACustomizationStore(
            folder: fm.temporaryDirectory.appendingPathComponent("UnpackedAppsTests-\(UUID().uuidString)"),
            forKnownBuilds: false)
        defer {
            try? fm.removeItem(at: file)
            try? fm.removeItem(at: store.folder)
        }
        let info = try #require(IPALibrary.appInfo(at: file))
        #expect(info.minimumOS == "99.0")
        #expect(store.effectiveInfo(of: info, ipa: file).minimumOS == "99.0")

        var lowered = IPACustomization()
        lowered.minimumOS = "15.0"
        try store.save(lowered, icon: nil, bundleID: "com.example.app")
        #expect(store.effectiveInfo(of: info, ipa: file).minimumOS == "15.0")
    }

    @Test("An iOS is in a range by its numbers, and a bound that isn't a version is none")
    func ranges() {
        let iOS = OperatingSystemVersion(majorVersion: 26, minorVersion: 4, patchVersion: 1)
        #expect(SideStoreDownloader.runs(on: iOS, from: nil, to: nil))
        #expect(SideStoreDownloader.runs(on: iOS, from: "9.0", to: nil))
        #expect(SideStoreDownloader.runs(on: iOS, from: "26.4.1", to: "26.4.1"))
        #expect(!SideStoreDownloader.runs(on: iOS, from: "26.10", to: nil))
        #expect(!SideStoreDownloader.runs(on: iOS, from: nil, to: "26.4"))
        #expect(SideStoreDownloader.runs(on: iOS, from: "any", to: ""))
    }
}
