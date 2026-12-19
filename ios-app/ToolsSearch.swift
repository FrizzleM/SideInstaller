import SwiftUI

/// The submitted filter never changes until the user presses Search.
struct ToolsSearchState: Equatable {
    private(set) var query = ""
    var draft = ""
    private(set) var isPresented = false

    var hasQuery: Bool { !query.isEmpty }

    mutating func open() {
        draft = query
        isPresented = true
    }

    mutating func submit() {
        query = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        draft = query
        isPresented = false
    }

    mutating func cancel() {
        draft = query
        isPresented = false
    }

    mutating func clear() {
        query = ""
        draft = ""
        isPresented = false
    }

    func matches(_ text: String) -> Bool {
        query.isEmpty || query.split(whereSeparator: \.isWhitespace)
            .allSatisfy { text.localizedCaseInsensitiveContains(String($0)) }
    }
}

/// One shared horizontal geometry for both the editing and submitted field.
/// The active field is keyboard-adjacent; after submission it docks beneath
/// the layout picker, with identical width, padding, and corner radius.
struct ToolsSearchBar<Field: View, Trailing: View>: View {
    @ViewBuilder let field: () -> Field
    @ViewBuilder let trailing: () -> Trailing

    var body: some View {
        HStack(spacing: 8) {
            BundledLogo.glyph("SearchLogo", fallback: "magnifyingglass")
                .resizable()
                .scaledToFit()
                .frame(width: 28, height: 28)
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
                .padding(.leading, 12)
            field()
            trailing()
                .padding(.trailing, 2)
        }
        .frame(maxWidth: .infinity, minHeight: 48)
        .background(Theme.raised, in: RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).strokeBorder(Theme.hairline, lineWidth: 1))
    }
}

/// Shared dock for the Tools layout picker and the My apps expiry filter.
struct ToolsSearchDock<Picker: View>: View {
    @Binding var search: ToolsSearchState
    let placeholder: String
    @ViewBuilder let picker: () -> Picker
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 10) {
                picker()
                if !search.hasQuery {
                    Button(action: openSearch) {
                        BundledLogo.image("SearchLogo")
                            .resizable().scaledToFit()
                            .frame(width: 44, height: 44)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                            .overlay(RoundedRectangle(cornerRadius: 14).strokeBorder(Theme.hairline))
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(SpatialPlainButtonStyle())
                    .accessibilityLabel(L(placeholder))
                    .transition(.opacity)
                }
            }
            if search.hasQuery {
                ToolsSearchBar {
                    Button(action: openSearch) {
                        Text(search.query)
                            .foregroundStyle(.primary)
                            .lineLimit(1)
                            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(L("Edit search"))
                } trailing: {
                    Button {
                        withAnimation(SpatialMotion.animation(reduceMotion)) { search.clear() }
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                            .font(.system(size: 20))
                            .frame(width: 44, height: 44)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(L("Clear search"))
                }
                .transition(.opacity)
            }
        }
    }

    private func openSearch() {
        SoundEffects.play(.tick)
        withAnimation(SpatialMotion.animation(reduceMotion)) { search.open() }
    }
}

/// A keyboard-aware search overlay, separate from the scroll view. The
/// tab content is blurred by RootView, not by a transparent modal snapshot.
struct ToolsSearchOverlay: View {
    @Binding var search: ToolsSearchState
    let placeholder: String
    let identifier: String
    var horizontalPadding: CGFloat = 16
    @FocusState private var focused: Bool
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.black.opacity(0.34)
                .ignoresSafeArea()
                .contentShape(Rectangle())
                .onTapGesture { dismiss(submit: false) }
                .accessibilityHidden(true)

            ToolsSearchBar {
                TextField(L(placeholder), text: $search.draft)
                    .foregroundStyle(.primary)
                    .font(.body)
                    .submitLabel(.search)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .focused($focused)
                    .onSubmit { dismiss(submit: true) }
                    .frame(minHeight: 44)
                    .accessibilityIdentifier(identifier)
            } trailing: {
                Button {
                    if search.draft.isEmpty {
                        dismiss(submit: false)
                    } else {
                        search.draft = ""
                        focused = true
                    }
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                        .font(.system(size: 20))
                        .frame(width: 44, height: 44)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(search.draft.isEmpty ? L("Cancel search") : L("Clear search text"))
            }
            .padding(.horizontal, horizontalPadding)
            .pageColumn()
            .padding(.bottom, 8)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .accessibilityAddTraits(.isModal)
        .accessibilityAction(.escape) { dismiss(submit: false) }
        .task {
            // Wait for the overlay to become part of the view hierarchy.
            await Task.yield()
            guard !Task.isCancelled, search.isPresented else { return }
            focused = true
        }
    }

    private func dismiss(submit: Bool) {
        focused = false
        withAnimation(SpatialMotion.animation(reduceMotion)) {
            if submit { search.submit() }
            else { search.cancel() }
        }
    }
}
