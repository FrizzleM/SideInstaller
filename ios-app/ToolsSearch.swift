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

/// A clean, scale-aware native vector symbol, shared by all search entry points.
struct SearchControlGlyph: View {
    var size: CGFloat = 18
    var body: some View {
        Image(systemName: "magnifyingglass")
            .font(.system(size: size, weight: .medium))
            .symbolRenderingMode(.monochrome)
            .foregroundStyle(.secondary)
            .accessibilityHidden(true)
    }
}

/// A submitted query occupies the navigation title instead of another row.
struct NavigationSearchQuery: View {
    @Binding var search: ToolsSearchState
    let open: () -> Void
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        HStack(spacing: 3) {
            Button(action: open) {
                HStack(spacing: 5) {
                    SearchControlGlyph(size: 13)
                    Text(search.query).font(.subheadline.weight(.medium)).lineLimit(1).truncationMode(.tail)
                }
                .foregroundStyle(.primary)
                .frame(maxWidth: .infinity, minHeight: 32, alignment: .leading)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(L("Edit search"))
            Button {
                withAnimation(SpatialMotion.animation(reduceMotion)) { search.clear() }
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(.secondary)
                    .frame(width: 28, height: 32)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(L("Clear search"))
        }
        .padding(.leading, 8)
        .padding(.trailing, 2)
        .frame(maxWidth: 220)
        .background(Theme.control, in: Capsule())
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
            SearchControlGlyph()
                .padding(.leading, 12)
            field()
            trailing()
                .padding(.trailing, 2)
        }
        .frame(maxWidth: .infinity, minHeight: 48)
        .background(Theme.control, in: Capsule())
        .overlay(Capsule().strokeBorder(Theme.hairline, lineWidth: 0.5))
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
            HStack(spacing: 8) {
                picker()
                if !search.hasQuery {
                    Button(action: openSearch) {
                        SearchControlGlyph()
                            .frame(width: SpatialMotion.touchTarget, height: SpatialMotion.touchTarget)
                            .background(Theme.control, in: Circle())
                            .contentShape(Circle())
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
                            .font(.system(size: 18, weight: .medium))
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
                        .font(.system(size: 18, weight: .medium))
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
