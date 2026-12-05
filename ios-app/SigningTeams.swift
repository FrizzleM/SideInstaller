import SwiftUI
import SideInstallerFFI

// MARK: - Teams

/// One of an Apple Account's developer teams, as a sign-in lists them when it
/// asks which signs (`SITeamCb` in sideinstaller.h documents the JSON). An
/// Apple Account is on the free team every account has, and on a paid Apple
/// Developer Program membership too when there is one, its own or a company's.
/// The pick is remembered for the Apple ID (`AccountStore.team(for:)`).
struct DeveloperTeam: Codable, Hashable, Identifiable {
    /// Free or paid, which decides how long what the team signs lasts. Rust
    /// tells them apart the way AltSign does (`team.rs`).
    enum Kind: String, Codable {
        /// The free team every Apple Account has: its apps last 7 days.
        case free
        /// An Apple Developer Program membership: its apps last a year.
        case paid
        /// Apple's listing didn't tell.
        case unknown
    }

    let teamId: String
    /// Apple's name for the team; empty when it gave none.
    let name: String
    let kind: Kind

    var id: String { teamId }

    /// "Frizzle (ABCDE12345)", or the ID alone for a team without a name.
    var named: String {
        let name = name.trimmingCharacters(in: .whitespacesAndNewlines)
        return name.isEmpty ? teamId : "\(name) (\(teamId))"
    }

    /// "Paid · Frizzle (ABCDE12345)": the kind first, as siboot lists it, so a
    /// line cut short still shows it. A team of unknown kind goes without one.
    var label: String {
        switch kind {
        case .free:    L("Free · %@", named)
        case .paid:    L("Paid · %@", named)
        case .unknown: named
        }
    }

    /// The teams a sign-in's question lists, or nil when `json` isn't that.
    static func list(json: String) -> [DeveloperTeam]? {
        try? JSONDecoder().decode([DeveloperTeam].self, from: Data(json.utf8))
    }

    /// The team a question starts on: the one that signed this copy of
    /// SideInstaller when it's one of `teams`, so a copy siboot installed with
    /// another team than Apple's first keeps renewing itself in place;
    /// otherwise Apple's first, the team that signed before teams could be
    /// picked.
    static func suggested(in teams: [DeveloperTeam],
                          signer: String? = InstalledSigner.teamID) -> DeveloperTeam? {
        teams.first { $0.teamId == signer } ?? teams.first
    }
}

/// The team that signed this copy of SideInstaller, read from its embedded
/// provisioning profile. Its bundle ID ends in that team's ID, so only that
/// team can refresh it in place.
enum InstalledSigner {
    /// Nil without a readable profile, as in the simulator.
    static let teamID: String? = {
        guard let url = Bundle.main.url(forResource: "embedded", withExtension: "mobileprovision"),
              let data = try? Data(contentsOf: url),
              let profile = ProvisioningProfile(data: data) else { return nil }
        let team = profile.entitlements["com.apple.developer.team-identifier"] as? String
            ?? profile.teamIdentifier
        return team?.isEmpty == false ? team : nil
    }()
}

// MARK: - The certificate that signed SideInstaller

extension InstalledSigner {
    /// Serial numbers of the certificates in this copy's code signature, as the
    /// developer portal writes them: the development certificate SideInstaller
    /// was signed with, and Apple's above it, which no team lists. Revoking
    /// that certificate stops SideInstaller from opening (`DevCert
    /// .signedSideInstaller`). Read from the signature rather than the profile,
    /// which names every certificate the team had when it was made. Empty when
    /// the signature can't be read, as in the simulator.
    static let certificateSerials: Set<String> = {
        guard let url = Bundle.main.executableURL,
              let data = try? Data(contentsOf: url, options: .alwaysMapped) else { return [] }
        return Set(CodeSignature.certificates(inExecutable: data)
            .compactMap(CodeSignature.serialNumber(ofCertificate:)))
    }()
}

/// Reads the certificates out of a Mach-O file's code signature: the CMS blob
/// in its `LC_CODE_SIGNATURE` super blob holds the signing certificate and the
/// chain above it.
enum CodeSignature {
    /// The DER certificates in the signature of the first slice that has one.
    static func certificates(inExecutable data: Data) -> [Data] {
        let bytes = Bytes(data: data)
        for slice in slices(bytes) {
            if let cms = cmsBlob(bytes, slice: slice) {
                return certificates(inSignedData: bytes, cms)
            }
        }
        return []
    }

    /// A certificate's serial number the way the developer portal lists it.
    static func serialNumber(ofCertificate der: Data) -> String? {
        let bytes = Bytes(data: der)
        guard let cert = bytes.element(at: 0, end: bytes.count), cert.tag == 0x30,
              let tbs = bytes.children(of: cert.content).first, tbs.tag == 0x30,
              // A v3 certificate's [0] version comes first.
              let serial = bytes.children(of: tbs.content).first(where: { $0.tag == 0x02 }),
              !serial.content.isEmpty else { return nil }
        return portalSerial(serial.content.map { String(format: "%02X", bytes[$0]) }.joined())
    }

    /// `serial` as the portal writes serials: uppercase hex, no leading zeros.
    static func portalSerial(_ serial: String) -> String {
        let trimmed = serial.uppercased().drop { $0 == "0" }
        return trimmed.isEmpty ? "0" : String(trimmed)
    }

    // MARK: Mach-O

    /// A fat file's slices, or the whole of a thin one.
    private static func slices(_ bytes: Bytes) -> [Range<Int>] {
        guard let magic = bytes.uint32(at: 0, bigEndian: true) else { return [] }
        guard magic == 0xCAFE_BABE || magic == 0xCAFE_BABF else { return [0..<bytes.count] }
        let wide = magic == 0xCAFE_BABF   // fat_arch_64
        guard let count = bytes.uint32(at: 4, bigEndian: true), count <= 32 else { return [] }
        return (0..<Int(count)).compactMap { index in
            let entry = 8 + index * (wide ? 32 : 20)
            let offset = wide ? bytes.uint64(at: entry + 8) : bytes.uint32(at: entry + 8, bigEndian: true).map(UInt64.init)
            let size = wide ? bytes.uint64(at: entry + 16) : bytes.uint32(at: entry + 12, bigEndian: true).map(UInt64.init)
            guard let offset, let size, offset <= UInt64(bytes.count),
                  size <= UInt64(bytes.count) - offset else { return nil }
            return Int(offset)..<Int(offset + size)
        }
    }

    /// The CMS signature in a thin slice's code signature, if it has one.
    private static func cmsBlob(_ bytes: Bytes, slice: Range<Int>) -> Range<Int>? {
        let base = slice.lowerBound
        let header: Int
        switch bytes.uint32(at: base, bigEndian: false) {
        case 0xFEED_FACF: header = 32   // MH_MAGIC_64
        case 0xFEED_FACE: header = 28   // MH_MAGIC
        default: return nil
        }
        guard let commands = bytes.uint32(at: base + 16, bigEndian: false) else { return nil }
        var at = base + header
        for _ in 0..<min(Int(commands), 4096) {
            guard let command = bytes.uint32(at: at, bigEndian: false),
                  let size = bytes.uint32(at: at + 4, bigEndian: false), size >= 8 else { return nil }
            if command == 0x1D {   // LC_CODE_SIGNATURE
                guard let offset = bytes.uint32(at: at + 8, bigEndian: false),
                      let length = bytes.uint32(at: at + 12, bigEndian: false) else { return nil }
                return signatureSlot(bytes, superBlob: base + Int(offset), end: min(base + Int(offset) + Int(length), slice.upperBound))
            }
            at += Int(size)
        }
        return nil
    }

    /// The content of the super blob's CMS slot (`CSSLOT_SIGNATURESLOT`), a blob
    /// wrapper around the DER signature.
    private static func signatureSlot(_ bytes: Bytes, superBlob: Int, end: Int) -> Range<Int>? {
        guard bytes.uint32(at: superBlob, bigEndian: true) == 0xFADE_0CC0,   // CSMAGIC_EMBEDDED_SIGNATURE
              let count = bytes.uint32(at: superBlob + 8, bigEndian: true) else { return nil }
        for index in 0..<min(Int(count), 64) {
            let entry = superBlob + 12 + index * 8
            guard bytes.uint32(at: entry, bigEndian: true) == 0x10000,
                  let offset = bytes.uint32(at: entry + 4, bigEndian: true) else { continue }
            let blob = superBlob + Int(offset)
            guard bytes.uint32(at: blob, bigEndian: true) == 0xFADE_0B01,   // CSMAGIC_BLOBWRAPPER
                  let length = bytes.uint32(at: blob + 4, bigEndian: true), length > 8,
                  blob + Int(length) <= end else { return nil }
            return blob + 8..<blob + Int(length)
        }
        return nil
    }

    // MARK: CMS

    /// `ContentInfo { signedData, [0] SignedData { …, [0] certificates, … } }`.
    private static func certificates(inSignedData bytes: Bytes, _ cms: Range<Int>) -> [Data] {
        guard let info = bytes.element(at: cms.lowerBound, end: cms.upperBound), info.tag == 0x30,
              let wrapper = bytes.children(of: info.content).dropFirst().first, wrapper.tag == 0xA0,
              let signedData = bytes.children(of: wrapper.content).first, signedData.tag == 0x30,
              let certificates = bytes.children(of: signedData.content).first(where: { $0.tag == 0xA0 })
        else { return [] }
        return bytes.children(of: certificates.content)
            .filter { $0.tag == 0x30 }
            .map { bytes.data($0.whole) }
    }

    /// `Data` read by offset from its start, with DER elements found by range.
    private struct Bytes {
        let data: Data
        var count: Int { data.count }

        subscript(_ index: Int) -> UInt8 { data[data.startIndex + index] }

        func data(_ range: Range<Int>) -> Data {
            data.subdata(in: data.startIndex + range.lowerBound..<data.startIndex + range.upperBound)
        }

        func uint32(at index: Int, bigEndian: Bool) -> UInt32? {
            guard index >= 0, index <= count - 4 else { return nil }
            return (0..<4).reduce(UInt32(0)) { $0 << 8 | UInt32(self[index + (bigEndian ? $1 : 3 - $1)]) }
        }

        /// Big-endian, as a fat header writes it.
        func uint64(at index: Int) -> UInt64? {
            guard index >= 0, index <= count - 8 else { return nil }
            return (0..<8).reduce(UInt64(0)) { $0 << 8 | UInt64(self[index + $1]) }
        }

        struct Element {
            let tag: UInt8
            let content: Range<Int>
            let whole: Range<Int>
        }

        /// The DER element at `start`, if it fits before `end`.
        func element(at start: Int, end: Int) -> Element? {
            guard start >= 0, start + 2 <= end, end <= count else { return nil }
            let tag = self[start]
            var at = start + 2
            var length = Int(self[start + 1])
            if length >= 0x80 {
                // 0x80 alone is BER's indefinite length, which DER doesn't use.
                let digits = length & 0x7F
                guard (1...4).contains(digits), at + digits <= end else { return nil }
                length = (0..<digits).reduce(0) { $0 << 8 | Int(self[at + $1]) }
                at += digits
            }
            guard length <= end - at else { return nil }
            return Element(tag: tag, content: at..<at + length, whole: start..<at + length)
        }

        /// The elements one after another in `range`.
        func children(of range: Range<Int>) -> [Element] {
            var elements: [Element] = []
            var at = range.lowerBound
            while at < range.upperBound, let element = element(at: at, end: range.upperBound) {
                elements.append(element)
                at = element.whole.upperBound
            }
            return elements
        }
    }
}

// MARK: - The question

/// The team sheet's state: the question it shows, and whose it is.
struct TeamQuestion: Equatable {
    /// The request the sheet answers (`TeamRequests`).
    let request: Int
    /// The sign-in that asks (`AppleSignInTicket.id`).
    let signIn: Int
    /// The Apple ID whose teams these are.
    let appleID: String
    /// The account's teams, in Apple's order.
    let teams: [DeveloperTeam]
    /// The team the sheet starts on (`DeveloperTeam.suggested`).
    let suggested: DeveloperTeam
    /// True when the pick is remembered for the Apple ID, as it is for one
    /// saved in Settings › Account. Side by Side's sign-in with someone
    /// else's Apple ID keeps nothing.
    let remembers: Bool
}

/// The team callback every Apple ID sign-in hands Rust, with its
/// `AppleSignInTicket` as the context, as the 2FA callback has.
let appleSignInTeamCallback: SITeamCb = { ctx, teams, outBuf, bufLen in
    guard let ticket = AppleSignInTicket.from(context: ctx) else { return 0 }
    return Engine.shared.answerTeam(request: teams, outBuf: outBuf, len: Int(bufLen), for: ticket)
}

// MARK: - Team sheet

/// Asks which developer team signs, when a sign-in finds the Apple Account on
/// more than one and none of them picked yet. Starts on the suggested team;
/// closing it stops the sign-in. Shown in the sheet the 2FA prompt uses, which
/// it takes over once the code has gone through.
struct TeamSheet: View {
    @Environment(Engine.self) private var engine
    /// Declared so every label redraws when the language changes.
    @EnvironmentObject private var loc: Localizer

    let question: TeamQuestion

    /// The team tapped, if one was: until then the suggested one is ticked.
    @State private var picked: String?

    private var selected: DeveloperTeam {
        question.teams.first { $0.teamId == picked } ?? question.suggested
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Text(L("This Apple Account is on %d developer teams. Pick the one that signs.",
                           question.teams.count))
                        .foregroundStyle(.secondary)
                    // Enumerated, so a language switch relabels every row.
                    ForEach(Array(question.teams.enumerated()), id: \.element.id) { _, team in
                        Button { picked = team.teamId } label: { row(team) }
                            .buttonStyle(.plain, sound: .tick)
                    }
                } footer: {
                    // Whose teams they are: Side by Side can sign in with
                    // someone else's Apple ID.
                    Label(question.appleID, systemImage: "person.crop.circle")
                }
                Section {
                    Text(note)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle(L("Which Team?"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(L("Cancel")) { engine.cancelTeamQuestion(question) }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(L("Continue")) { engine.answerTeamQuestion(selected, to: question) }
                        .fontWeight(.semibold)
                }
            }
        }
        // Another sign-in's question starts on its own suggestion.
        .onChange(of: question.request) { _, _ in picked = nil }
    }

    /// One team: its label, ticked when it's the one that would sign.
    private func row(_ team: DeveloperTeam) -> some View {
        let isSelected = team.teamId == selected.teamId
        return HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text(team.label)
                    .font(.subheadline.weight(isSelected ? .medium : .regular))
                if team.teamId == InstalledSigner.teamID {
                    Text(L("Signed this copy of SideInstaller"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer(minLength: 8)
            Image(systemName: "checkmark")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(Theme.accent)
                .opacity(isSelected ? 1 : 0)
        }
        .foregroundStyle(.primary)
        .contentShape(Rectangle())
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    /// What the pick decides, and how long it holds.
    private var note: String {
        var text = L("A free team's apps last 7 days; a paid team's last a year.")
            + " " + L("An app installed with another team isn't replaced: signing it with this one installs a second copy.")
        if question.remembers {
            text += " " + L("SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.")
        }
        return text
    }
}
