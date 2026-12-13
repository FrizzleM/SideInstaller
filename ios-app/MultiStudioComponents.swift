import SwiftUI

struct MultiPageHeading: View {
    var title: String
    var subtitle: String
    var icon: String
    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 5) {
                Text(subtitle.uppercased()).font(.caption2.weight(.semibold)).tracking(1.5).foregroundStyle(Theme.accent)
                Text(title).font(.largeTitle.weight(.bold)).foregroundStyle(.primary).fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
            Image(systemName: icon).font(.system(size: 25, weight: .medium))
                .foregroundStyle(Theme.accent).frame(width: 54, height: 54)
                .background(Theme.accent.opacity(0.12), in: RoundedRectangle(cornerRadius: 18))
                .accessibilityHidden(true)
        }.frame(maxWidth: .infinity, alignment: .leading)
    }
}
struct MultiStepHeading: View {
    var number: String
    var title: String
    var body: some View {
        HStack(spacing: 9) {
            Text(number).font(.caption.monospacedDigit().weight(.bold)).foregroundStyle(Theme.accent)
                .padding(7).background(Theme.accent.opacity(0.12), in: RoundedRectangle(cornerRadius: 8))
            Text(title).font(.headline)
            Spacer()
        }
    }
}
struct MultiSearchField: View {
    @Binding var text: String
    var placeholder: String
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass").foregroundStyle(Theme.muted)
            TextField(placeholder, text: $text).autocorrectionDisabled()
            if !text.isEmpty {
                Button { text = "" } label: {
                    Image(systemName: "xmark.circle.fill").foregroundStyle(Theme.muted)
                }.buttonStyle(.plain).accessibilityLabel("Clear search")
            }
        }.padding(12).background(Theme.raised, in: RoundedRectangle(cornerRadius: 14))
    }
}
struct MultiStat: View {
    var value: String
    var title: String
    var icon: String
    var color: Color
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon).font(.caption).foregroundStyle(color)
            Text(value).font(.title2.weight(.bold)).monospacedDigit()
            Text(title).font(.caption2).foregroundStyle(.secondary).lineLimit(2)
        }.frame(maxWidth: .infinity, alignment: .leading).padding(12)
        .background(Theme.card, in: RoundedRectangle(cornerRadius: 18))
        .accessibilityElement(children: .combine)
    }
}
struct MultiDirectoryRow: View {
    var title: String
    var detail: String
    var icon: String
    var showsChevron = true
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon).font(.system(size: 18, weight: .medium))
                .foregroundStyle(Theme.accent).frame(width: 42, height: 42)
                .background(Theme.accent.opacity(0.12), in: RoundedRectangle(cornerRadius: 13))
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.subheadline.weight(.semibold)).foregroundStyle(.primary)
                Text(detail).font(.caption).foregroundStyle(.secondary)
            }
            Spacer(minLength: 5)
            if showsChevron { Image(systemName: "chevron.right").font(.caption.weight(.semibold)).foregroundStyle(Theme.muted) }
        }.padding(12).frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.card).contentShape(Rectangle())
    }
}
