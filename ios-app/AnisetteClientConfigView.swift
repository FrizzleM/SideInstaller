import SwiftUI
import UniformTypeIdentifiers

/// Settings › Anisette Server › Client config: what sign-in tells Apple about
/// the device, by hand. Nothing is used until Save.
struct AnisetteClientConfigView: View {
    @Environment(Engine.self) private var engine
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer

    /// What the fields hold.
    @State private var draft = AnisetteClientConfig.saved
    @State private var isAsking = false
    @State private var isImporting = false
    @State private var confirmsReset = false
    @State private var note: Note?

    private struct Note: Equatable {
        let text: String
        var failed = false
    }

    private typealias Field = AnisetteClientConfig.Field

    private var hasChanges: Bool { draft.cleaned != engine.clientConfig }

    var body: some View {
        Form {
            filesSection
            Section(L("Client")) {
                field(.clientInfo, L("Client info"), lines: 4)
                field(.userAgent, L("User agent"), lines: 2)
            }
            Section(L("Device")) {
                field(.customDeviceID, L("Device ID"), empty: L("Made by SideInstaller"))
                field(.customLocalUserID, L("Local user ID"), empty: L("Made by SideInstaller"))
                field(.customSerialNumber, L("Serial number"), empty: SideStoreAnisetteHandoff.serialNumber)
                field(.customRoutingInfo, L("Routing info"), empty: L("The server's"))
            }
            Section(L("Locale and Xcode")) {
                field(.customLocale, L("Locale"), empty: "en_US")
                field(.customTimeZone, L("Time zone"), empty: L("Not sent"))
                field(.customXcodeVersion, L("Xcode version"))
            }
            saveSection
        }
        .scrollDismissesKeyboard(.interactively)
        .navigationTitle(L("Client config"))
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $isImporting) {
            FileImporterRepresentableView(allowedContentTypes: [.json, .text]) { urls in
                isImporting = false
                if let url = urls.first { read(url) }
            }
            .ignoresSafeArea()
        }
        .alert(L("Reset the client config?"), isPresented: $confirmsReset) {
            Button(L("Reset"), role: .destructive) {
                draft = AnisetteClientConfig()
                save()
            }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("SideInstaller goes back to its own values."))
        }
    }

    // MARK: Files

    private var filesSection: some View {
        Section {
            Button { askServer() } label: {
                HStack {
                    Label(L("Use the server's"), systemImage: "arrow.down.circle")
                    if isAsking {
                        Spacer()
                        ProgressView().controlSize(.small)
                    }
                }
            }
            .disabled(isAsking)
            Button { isImporting = true } label: { Label(L("Import"), systemImage: "square.and.arrow.down") }
            Button { export() } label: { Label(L("Export"), systemImage: "square.and.arrow.up") }
                .disabled(hasChanges)
            if let note {
                Label(note.text, systemImage: note.failed ? "exclamationmark.triangle" : "checkmark.circle")
                    .font(.caption)
                    .foregroundStyle(note.failed ? AnyShapeStyle(Theme.negative) : AnyShapeStyle(.secondary))
            }
        } footer: {
            Text(L("What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use."))
        }
    }

    // MARK: Fields

    @ViewBuilder
    private func field(_ field: Field, _ label: String, empty: String? = nil, lines: Int = 1) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline) {
                Text(label).font(.subheadline)
                Spacer(minLength: 8)
                Text(verbatim: field.header)
                    .font(.caption2.monospaced())
                    .foregroundStyle(.secondary)
            }
            TextField(empty ?? field.ownValue ?? "", text: Binding(get: { draft[field] },
                                                                   set: { draft[field] = $0; note = nil }),
                      axis: lines > 1 ? .vertical : .horizontal)
                .startsWithLanguage()
                .lineLimit(1...lines)
                .font(.footnote.monospaced())
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.done)
                .accessibilityLabel(label)
            if field == .clientInfo, draft[field].contains("<macOS;") {
                Text(L("Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”."))
                    .font(.caption)
                    .foregroundStyle(Theme.warning)
            }
        }
        .padding(.vertical, 2)
    }

    // MARK: Saving

    private var saveSection: some View {
        Section {
            if hasChanges || engine.clientConfig.isEmpty {
                Button(L("Save")) { save() }
                    .disabled(!hasChanges || engine.savedAccountInUse)
            }
            if hasChanges {
                Button(L("Discard changes")) { draft = engine.clientConfig; note = nil }
            } else if !engine.clientConfig.isEmpty {
                Button(L("Reset"), role: .destructive) { confirmsReset = true }
                    .disabled(engine.savedAccountInUse)
            }
        } footer: {
            if engine.savedAccountInUse {
                Text(L("The client config can't be changed while an app is being installed or refreshed."))
            }
        }
    }

    private func save() {
        if let field = draft.unusable {
            note = Note(text: L("%@ can't be that: only plain letters, digits and signs, on one line.", field.header),
                        failed: true)
            return
        }
        let isAnother = engine.setClientConfig(draft)
        draft = engine.clientConfig
        note = Note(text: isAnother
                    ? L("Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.")
                    : L("Saved."))
        SoundEffects.play(.success)
    }

    private func askServer() {
        isAsking = true
        note = nil
        Task {
            defer { isAsking = false }
            do {
                let (server, config) = try await AnisetteClientConfig
                    .ofServer(Array(engine.anisetteCandidates().prefix(3)))
                draft[.clientInfo] = config[.clientInfo]
                draft[.userAgent] = config[.userAgent]
                let name = URL(string: server)?.host ?? server
                note = Note(text: L("That's what %@ says. Save to use it.", name))
            } catch {
                note = Note(text: Self.text(error), failed: true)
            }
        }
    }

    private func read(_ url: URL) {
        do {
            // One is under a kilobyte.
            guard let size = try url.resourceValues(forKeys: [.fileSizeKey]).fileSize, size <= 1 << 20 else {
                throw AnisetteClientConfig.NotAConfig()
            }
            draft = try AnisetteClientConfig(file: Data(contentsOf: url))
            note = Note(text: L("Read %@. Save to use it.", url.lastPathComponent))
        } catch {
            note = Note(text: Self.text(error), failed: true)
        }
    }

    private func export() {
        do {
            let folder = FileManager.default.temporaryDirectory
                .appendingPathComponent("Client config", isDirectory: true)
            try? FileManager.default.removeItem(at: folder)
            try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
            let file = folder.appendingPathComponent("anisette-config.json")
            try engine.clientConfig.file().write(to: file, options: .atomic)
            FileShare.present(file)
        } catch {
            note = Note(text: Self.text(error), failed: true)
        }
    }

    private static func text(_ error: Error) -> String {
        (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
    }
}
