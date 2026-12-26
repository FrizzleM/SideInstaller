import Foundation

/// A way an app asks the debugger for JIT memory, told by the breakpoint in
/// its code (`JITProtocol`).
enum JITRequest: UInt16, CaseIterable {
    /// `brk #0xf00d`: the universal calls.
    case universal = 0xf00d
    /// `brk #0x69`: the legacy call.
    case legacy = 0x69

    /// The breakpoint's instruction.
    var instruction: UInt32 { 0xD420_0000 | UInt32(rawValue) << 5 }
}

/// Looks for `JITRequest`s in an executable, read from its first byte on a
/// piece at a time, so an app of hundreds of megabytes is never in memory
/// whole. Only the code of its first slice is looked at.
struct JITCodeScan {
    private(set) var found: Set<JITRequest> = []
    /// The file's first bytes, kept until its load commands are all there.
    private var head = Data()
    /// Where the code is in the file, once the load commands say.
    private var text: Range<Int>?
    /// Where the next piece starts, less what `rest` holds.
    private var position = 0
    /// The bytes after the last whole instruction.
    private var rest = Data()

    /// Load commands never take this much: what goes past it isn't an
    /// executable.
    private static let largestHead = 8 << 20

    /// Takes the next piece. False once there's nothing left to find.
    mutating func take(_ piece: Data) -> Bool {
        guard text == nil else { return look(at: piece) }
        head.append(piece)
        guard let range = MachOEditor.code(inHeader: head) else { return head.count < Self.largestHead }
        text = range
        let start = head
        head = Data()
        return look(at: start)
    }

    private mutating func look(at piece: Data) -> Bool {
        guard let text else { return true }
        let bytes = rest + piece
        let whole = bytes.count & ~3
        // Both ends are multiples of 4: a segment starts on a page.
        let from = max(text.lowerBound - position, 0), to = min(text.upperBound - position, whole)
        if from < to {
            let (universal, legacy) = (JITRequest.universal.instruction, JITRequest.legacy.instruction)
            var (hasUniversal, hasLegacy) = (false, false)
            bytes.withUnsafeBytes { raw in
                for offset in stride(from: from, to: to & ~3, by: 4) {
                    let word = raw.loadUnaligned(fromByteOffset: offset, as: UInt32.self)
                    if word == universal { hasUniversal = true }
                    if word == legacy { hasLegacy = true }
                }
            }
            if hasUniversal { found.insert(.universal) }
            if hasLegacy { found.insert(.legacy) }
        }
        rest = Data(bytes.dropFirst(whole))
        position += whole
        return position < text.upperBound && found.count < JITRequest.allCases.count
    }
}

extension IPALibrary {
    /// How the app in an IPA asks for JIT, from its executable's code: empty
    /// when it doesn't, nil when it can't be read.
    static func jitRequests(inIPA url: URL) -> Set<JITRequest>? {
        guard let files = archiveFiles(at: url),
              let info = files.first(where: { file in
                  let parts = file.path.split(separator: "/", omittingEmptySubsequences: false)
                  return parts.count == 3 && parts[0] == "Payload" && parts[1].hasSuffix(".app")
                      && parts[2] == "Info.plist"
              }),
              let raw = contents(of: info, in: url),
              let plist = try? PropertyListSerialization.propertyList(from: raw, format: nil) as? [String: Any],
              let executable = plist["CFBundleExecutable"] as? String,
              let file = files.first(where: { $0.path == info.path.dropLast("Info.plist".count) + executable })
        else { return nil }
        var scan = JITCodeScan()
        guard read(file, in: url, { scan.take($0) }) else { return nil }
        return scan.found
    }
}
