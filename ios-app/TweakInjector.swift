import Foundation
import SideInstallerFFI

/// Puts tweaks into an unpacked app before it's signed, as Feather's
/// `TweakHandler` does: each library is copied into the app's Frameworks
/// folder and the app's executable is made to load it.
///
/// A tweak comes as a `.dylib`, a `.framework`, or a `.deb` package, whose
/// tweak libraries (`Library/MobileSubstrate/DynamicLibraries`, rootless or
/// not) are loaded and whose other libraries and frameworks only come along
/// for them to use. Tweaks hook with Substrate, which isn't on an iPhone that
/// isn't jailbroken; ElleKit, which offers the same functions (and
/// libhooker's), is added as `CydiaSubstrate.framework` for those that need
/// it. Their jailbreak paths for it, and for libraries that came along, are
/// pointed inside the app.
enum TweakInjector {

    enum Failure: LocalizedError {
        case unpack(String, String)
        case nothingInside(String)
        case notARM64(String)
        case unsupported(String)
        case missingElleKit

        var errorDescription: String? {
            switch self {
            case .unpack(let name, let reason): L("Couldn't unpack %@: %@", name, reason)
            case .nothingInside(let name): L("%@ has no tweak library in it.", name)
            case .notARM64(let name): L("%@ isn't built for this iPhone (arm64).", name)
            case .unsupported(let name): L("%@ isn't a .deb, .dylib or .framework.", name)
            case .missingElleKit: L("SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.")
            }
        }
    }

    /// What a tweak file brings, found without changing the app.
    struct Contents {
        /// Libraries the app is made to load: paths inside the unpacked tweak.
        var load: [URL] = []
        /// Libraries and frameworks they use, copied in but not loaded.
        var libraries: [URL] = []
        /// Resource bundles, copied to the app's root, as Feather does.
        var bundles: [URL] = []
    }

    /// A summary of a tweak for the Customize sheet.
    struct Summary: Equatable {
        /// Names of the libraries the app is made to load.
        var loads: [String]
        /// How many other libraries come along.
        var libraries: Int
        /// It hooks with Substrate or libhooker, so ElleKit is added.
        var needsSubstrate: Bool
        /// Jailbreak libraries it loads that nothing added brings.
        var missing: [String]
    }

    // MARK: Reading a tweak

    /// What `tweak` holds. A `.deb` is unpacked into `work`. Blocking.
    static func contents(of tweak: URL, work: URL) throws -> Contents {
        let name = tweak.lastPathComponent
        switch tweak.pathExtension.lowercased() {
        case "dylib":
            return Contents(load: [tweak])
        case "framework":
            return Contents(load: [tweak])
        case "deb":
            let out = work.appendingPathComponent(UUID().uuidString, isDirectory: true)
            var error: UnsafeMutablePointer<CChar>?
            let rc = si_extract_deb(tweak.path, out.path, &error)
            guard rc == 0 else {
                let message = error.map { String(cString: $0) } ?? "rc=\(rc)"
                error.map { si_string_free($0) }
                throw Failure.unpack(name, message)
            }
            var found = Contents()
            // Rootful packages install at /, rootless ones under /var/jb.
            for root in [out, out.appendingPathComponent("var/jb", isDirectory: true)] {
                for folder in ["Library/MobileSubstrate/DynamicLibraries", "usr/lib/TweakInject"] {
                    found.load += entries(root.appendingPathComponent(folder), ext: "dylib")
                }
                found.libraries += entries(root.appendingPathComponent("Library/Frameworks"), ext: "framework")
                    .filter { $0.lastPathComponent != "CydiaSubstrate.framework" }
                found.libraries += entries(root.appendingPathComponent("usr/lib"), ext: "dylib")
                    .filter { !substrateLibraryNames.contains($0.lastPathComponent) }
                found.bundles += bundles(in: root.appendingPathComponent("Library/Application Support"))
            }
            // A package of frameworks alone is loaded as it is.
            if found.load.isEmpty {
                found.load = found.libraries.filter { $0.pathExtension == "framework" }
                found.libraries.removeAll { $0.pathExtension == "framework" }
            }
            guard !found.load.isEmpty else { throw Failure.nothingInside(name) }
            return found
        default:
            throw Failure.unsupported(name)
        }
    }

    /// What `tweak` would do to an app, for the sheet. Blocking.
    static func summary(of tweak: URL) throws -> Summary {
        let fm = FileManager.default
        let work = fm.temporaryDirectory.appendingPathComponent("tweak-summary-\(UUID().uuidString)", isDirectory: true)
        defer { try? fm.removeItem(at: work) }
        let found = try contents(of: tweak, work: work)
        // Named as `bundledName` names what a library loads.
        let brought = Set((found.load + found.libraries).compactMap { item in
            machO(of: item).map { binary in
                item.pathExtension == "framework"
                    ? "\(item.lastPathComponent)/\(binary.lastPathComponent)" : binary.lastPathComponent
            }
        })
        var needsSubstrate = false, missing = Set<String>()
        for binary in (found.load + found.libraries).compactMap(machO) {
            guard MachOEditor.isMachO(binary) else { throw Failure.notARM64(binary.lastPathComponent) }
            for path in MachOEditor.dylibs(of: binary) {
                if substratePaths.contains(path) {
                    needsSubstrate = true
                } else if isJailbreakPath(path), !brought.contains(bundledName(of: path)) {
                    missing.insert(path)
                }
            }
        }
        return Summary(loads: found.load.map(\.lastPathComponent), libraries: found.libraries.count,
                       needsSubstrate: needsSubstrate, missing: missing.sorted())
    }

    // MARK: Injecting

    /// Copies `tweaks` into the app at `app`, whose executable is `executable`,
    /// and makes it load them; its extensions too with `intoExtensions`.
    /// Returns what it did, for the log. Blocking.
    static func inject(_ tweaks: [URL], into app: URL, executable: String, intoExtensions: Bool) throws -> [String] {
        guard !tweaks.isEmpty else { return [] }
        let fm = FileManager.default
        let work = fm.temporaryDirectory.appendingPathComponent("tweaks-\(UUID().uuidString)", isDirectory: true)
        defer { try? fm.removeItem(at: work) }
        let frameworks = app.appendingPathComponent("Frameworks", isDirectory: true)
        try fm.createDirectory(at: frameworks, withIntermediateDirectories: true)

        var done: [String] = []
        var loads: [String] = []          // paths under Frameworks/, in order
        var binaries: [URL] = []          // every Mach-O copied in
        for tweak in tweaks {
            let found = try contents(of: tweak, work: work)
            for item in found.load + found.libraries {
                let placed = try copy(item, into: frameworks)
                guard let binary = machO(of: placed) else { continue }
                switch try MachOEditor.thinToARM64(binary) {
                case .noARM64: throw Failure.notARM64(item.lastPathComponent)
                case .thinned, .unchanged: break
                }
                binaries.append(binary)
                if found.load.contains(item) {
                    loads.append(String(binary.path.dropFirst(frameworks.path.count + 1)))
                }
            }
            for bundle in found.bundles {
                _ = try copy(bundle, into: app)
            }
            done.append("added tweak \(tweak.lastPathComponent)")
        }

        // Jailbreak paths become paths inside the app.
        var needsSubstrate = false
        for binary in binaries {
            let changed = try MachOEditor.changeDylibPaths(in: binary) { path in
                if substratePaths.contains(path) {
                    needsSubstrate = true
                    return substrateLoadPath
                }
                guard isJailbreakPath(path) || path.hasPrefix("@rpath/") || path.hasPrefix("/usr/lib/") else { return nil }
                let name = bundledName(of: path)
                let inApp = frameworks.appendingPathComponent(name)
                guard fm.fileExists(atPath: inApp.path) else {
                    if isJailbreakPath(path) {
                        done.append("⚠️ \(binary.lastPathComponent) loads \(path), which no tweak added")
                    }
                    return nil
                }
                return "@rpath/\(name)"
            }
            if !changed.isEmpty {
                done.append("\(binary.lastPathComponent) now finds \(changed.joined(separator: ", ")) inside the app")
            }
        }
        if needsSubstrate {
            let substrate = frameworks.appendingPathComponent("CydiaSubstrate.framework", isDirectory: true)
            if fm.fileExists(atPath: substrate.path) {
                done.append("kept the app's own CydiaSubstrate.framework")
            } else {
                try addElleKit(at: substrate)
                done.append("added ElleKit as CydiaSubstrate.framework")
            }
        }

        // The app loads them, last in its load order.
        let mainBinary = app.appendingPathComponent(executable)
        try MachOEditor.addRPath("@executable_path/Frameworks", to: mainBinary)
        for load in loads {
            try MachOEditor.addDylib("@rpath/\(load)", to: mainBinary)
        }
        done.append("\(executable) loads \(loads.joined(separator: ", "))")

        if intoExtensions {
            var count = 0
            for appex in extensions(in: app) {
                guard let binary = machO(of: appex) else { continue }
                try MachOEditor.addRPath("@executable_path/../../Frameworks", to: binary)
                for load in loads { try MachOEditor.addDylib("@rpath/\(load)", to: binary) }
                count += 1
            }
            if count > 0 { done.append("\(count) extension\(count == 1 ? "" : "s") load them too") }
        }
        return done
    }

    // MARK: ElleKit

    /// Where tweaks find Substrate once it's in the app.
    static let substrateLoadPath = "@rpath/CydiaSubstrate.framework/CydiaSubstrate"

    /// The paths tweaks load Substrate (or ElleKit, or libhooker, which ElleKit
    /// also provides) from, on rootful and rootless jailbreaks.
    static let substratePaths: Set<String> = {
        var paths: Set<String> = [substrateLoadPath]
        for root in ["", "/var/jb"] {
            paths.insert("\(root)/Library/Frameworks/CydiaSubstrate.framework/CydiaSubstrate")
            for name in substrateLibraryNames { paths.insert("\(root)/usr/lib/\(name)") }
        }
        for name in substrateLibraryNames { paths.insert("@rpath/\(name)") }
        return paths
    }()

    private static let substrateLibraryNames: Set<String> = [
        "libsubstrate.dylib", "libellekit.dylib", "libhooker.dylib",
    ]

    /// Writes SideInstaller's ElleKit build (scripts/build-ellekit.sh) as a
    /// framework at `url`.
    static func addElleKit(at url: URL) throws {
        guard let packed = Bundle.main.url(forResource: "CydiaSubstrate", withExtension: "lzfse"),
              let binary = try? (Data(contentsOf: packed) as NSData).decompressed(using: .lzfse) as Data
        else { throw Failure.missingElleKit }
        let fm = FileManager.default
        try fm.createDirectory(at: url, withIntermediateDirectories: true)
        try binary.write(to: url.appendingPathComponent("CydiaSubstrate"))
        let info: [String: Any] = [
            "CFBundleDevelopmentRegion": "en",
            "CFBundleExecutable": "CydiaSubstrate",
            "CFBundleIdentifier": "com.evelyneee.ellekit",
            "CFBundleInfoDictionaryVersion": "6.0",
            "CFBundleName": "CydiaSubstrate",
            "CFBundlePackageType": "FMWK",
            "CFBundleShortVersionString": "1.0",
            "CFBundleVersion": "1",
            "MinimumOSVersion": "15.0",
        ]
        try PropertyListSerialization.data(fromPropertyList: info, format: .xml, options: 0)
            .write(to: url.appendingPathComponent("Info.plist"))
        // ElleKit's BSD license asks for its notice to travel with it.
        if let license = Bundle.main.url(forResource: "ElleKit-LICENSE", withExtension: "txt") {
            try? fm.copyItem(at: license, to: url.appendingPathComponent("LICENSE.txt"))
        }
    }

    // MARK: Helpers

    /// Paths that only exist on a jailbroken iPhone.
    private static func isJailbreakPath(_ path: String) -> Bool {
        path.hasPrefix("/var/jb/") || path.hasPrefix("/Library/")
            || path.hasPrefix("/usr/lib/TweakInject/") || path.hasPrefix("/usr/local/")
    }

    /// What `path` would be called inside Frameworks: "X.framework/X" for a
    /// framework, the file name for a library.
    private static func bundledName(of path: String) -> String {
        let parts = path.split(separator: "/")
        if parts.count >= 2, parts[parts.count - 2].hasSuffix(".framework") {
            return "\(parts[parts.count - 2])/\(parts[parts.count - 1])"
        }
        return parts.last.map(String.init) ?? path
    }

    /// The Mach-O of a library, or of a framework or extension.
    private static func machO(of url: URL) -> URL? {
        switch url.pathExtension {
        case "framework", "appex":
            let info = NSDictionary(contentsOf: url.appendingPathComponent("Info.plist"))
            let name = info?["CFBundleExecutable"] as? String ?? url.deletingPathExtension().lastPathComponent
            let binary = url.appendingPathComponent(name)
            return FileManager.default.fileExists(atPath: binary.path) ? binary : nil
        default:
            return url
        }
    }

    /// Copies `item` into `folder`, replacing one of the same name.
    private static func copy(_ item: URL, into folder: URL) throws -> URL {
        let fm = FileManager.default
        let target = folder.appendingPathComponent(item.lastPathComponent)
        if fm.fileExists(atPath: target.path) { try fm.removeItem(at: target) }
        try fm.copyItem(at: item, to: target)
        return target
    }

    /// The real files (not links) in `folder` ending in `.ext`.
    private static func entries(_ folder: URL, ext: String) -> [URL] {
        let items = (try? FileManager.default.contentsOfDirectory(
            at: folder, includingPropertiesForKeys: [.isSymbolicLinkKey], options: [.skipsHiddenFiles])) ?? []
        return items
            .filter { $0.pathExtension.lowercased() == ext && (try? $0.resourceValues(forKeys: [.isSymbolicLinkKey]).isSymbolicLink) != true }
            .sorted { $0.lastPathComponent < $1.lastPathComponent }
    }

    /// Every `.bundle` under `folder`, not looking inside one once found.
    private static func bundles(in folder: URL) -> [URL] {
        var found: [URL] = []
        let walker = FileManager.default.enumerator(at: folder, includingPropertiesForKeys: nil, options: [.skipsHiddenFiles])
        while let url = walker?.nextObject() as? URL {
            if url.pathExtension == "bundle" {
                found.append(url)
                walker?.skipDescendants()
            }
        }
        return found
    }

    /// The app's extensions, in PlugIns and Extensions.
    private static func extensions(in app: URL) -> [URL] {
        ["PlugIns", "Extensions"].flatMap { folder in
            entries(app.appendingPathComponent(folder), ext: "appex")
        }
    }
}
