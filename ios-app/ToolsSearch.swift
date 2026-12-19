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

/// A keyboard-aware search overlay, separate from the scroll view. The
/// tab content is blurred by RootView, not by a transparent modal snapshot.
struct ToolsSearchOverlay: View {
    @Binding var search: ToolsSearchState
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
                TextField(L("Search tools"), text: $search.draft)
                    .foregroundStyle(.primary)
                    .font(.body)
                    .submitLabel(.search)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .focused($focused)
                    .onSubmit { dismiss(submit: true) }
                    .frame(minHeight: 44)
                    .accessibilityIdentifier("tools.search.input")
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
            .padding(.horizontal, 16)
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
