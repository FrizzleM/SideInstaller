import SwiftUI
import UIKit

// Shared motion tokens. A local, capped count per interaction is the only
// persisted motion data. No timestamps, identifiers or analytics.
enum SpatialMotion {
    static let touchTarget: CGFloat = 44
    static func count(_ key: String, defaults: UserDefaults = .standard) -> Int {
        min(8, max(0, defaults.integer(forKey: "multi.motion." + key)))
    }
    @discardableResult
    static func record(_ key: String, defaults: UserDefaults = .standard) -> Int {
        let next = min(8, count(key, defaults: defaults) + 1)
        defaults.set(next, forKey: "multi.motion." + key)
        return next
    }
    static func duration(_ uses: Int, base: Double = 0.28) -> Double {
        max(0.09, base * (1 - Double(min(8, max(0, uses))) * 0.08))
    }
    static func animation(_ reduceMotion: Bool, uses: Int = 0, base: Double = 0.28) -> Animation? {
        reduceMotion ? nil : .smooth(duration: duration(uses, base: base))
    }
    static func reveal(_ reduceMotion: Bool) -> AnyTransition {
        reduceMotion ? .identity : .modifier(
            active: SpatialMask(progress: 0), identity: SpatialMask(progress: 1))
    }
    static func iconSwap(_ reduceMotion: Bool) -> AnyTransition {
        reduceMotion ? .identity : .modifier(
            active: SpatialBlur(progress: 0), identity: SpatialBlur(progress: 1))
    }
}

private struct SpatialMask: AnimatableModifier {
    var progress: Double
    var animatableData: Double {
        get { progress }
        set { progress = newValue }
    }
    func body(content: Content) -> some View {
        content
            .mask(alignment: .top) {
                Rectangle().scaleEffect(x: 1, y: CGFloat(max(0, min(1, progress))), anchor: .top)
            }
            .opacity(max(0, min(1, progress)))
    }
}

private struct SpatialBlur: AnimatableModifier {
    var progress: Double
    var animatableData: Double {
        get { progress }
        set { progress = newValue }
    }
    func body(content: Content) -> some View {
        content.opacity(max(0, min(1, progress)))
            .blur(radius: 4 * (1 - max(0, min(1, progress))))
    }
}

struct SpatialIcon: View {
    let symbol: String
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    var body: some View {
        ZStack {
            Image(systemName: symbol)
                .id(symbol)
                .transition(SpatialMotion.iconSwap(reduceMotion))
        }
        .animation(SpatialMotion.animation(reduceMotion, base: 0.18), value: symbol)
        .accessibilityHidden(true)
    }
}

// Native buttons retain VoiceOver, keyboard, and system activation behavior.
struct SpatialPlainButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.modifier(PressFeedback(isPressed: configuration.isPressed))
    }
}

// The selection is one persistent capsule, not two alternating backgrounds.
// It follows horizontal swipes, with a tiny tilt based on projected momentum.
struct SpatialPillPicker<Value: Hashable>: View {
    @Binding var selection: Value
    let options: [(title: String, value: Value)]
    let accessibilityTitle: String
    let motionKey: String
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @GestureState private var tilt: Double = 0
    @State private var uses = 0

    var body: some View {
        HStack(spacing: 0) {
            ForEach(options.indices, id: \.self) { index in
                let option = options[index]
                Button {
                    select(option.value)
                } label: {
                    Text(option.title)
                        .font(.subheadline.weight(selection == option.value ? .semibold : .medium))
                        .foregroundStyle(selection == option.value ? .primary : .secondary)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity, minHeight: SpatialMotion.touchTarget)
                        .padding(.horizontal, 4)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(selection == option.value ? .isSelected : [])
            }
        }
        .background {
            GeometryReader { proxy in
                let width = proxy.size.width / CGFloat(max(1, options.count))
                let index = options.firstIndex(where: { $0.value == selection }) ?? 0
                Capsule()
                    .fill(Theme.raised)
                    .frame(width: max(0, width - 4), height: max(0, proxy.size.height - 4))
                    .rotationEffect(.degrees(reduceMotion ? 0 : tilt))
                    .offset(x: width * CGFloat(index) + 2, y: 2)
                    .animation(SpatialMotion.animation(reduceMotion, uses: uses), value: selection)
                    .animation(SpatialMotion.animation(reduceMotion, uses: uses, base: 0.15), value: tilt)
            }
            .allowsHitTesting(false)
        }
        .background(Theme.control, in: Capsule())
        .simultaneousGesture(DragGesture(minimumDistance: 16)
            .updating($tilt) { value, state, _ in
                guard !reduceMotion, abs(value.translation.width) > abs(value.translation.height) else { return }
                let momentum = value.predictedEndTranslation.width - value.translation.width
                state = Double(max(-3, min(3, momentum / 40))) * (1 - Double(uses) * 0.08)
            }
            .onEnded { value in
                guard abs(value.translation.width) > 25,
                      abs(value.translation.width) > abs(value.translation.height),
                      let index = options.firstIndex(where: { $0.value == selection }) else { return }
                let next = max(0, min(options.count - 1, index + (value.translation.width > 0 ? 1 : -1)))
                select(options[next].value)
            })
        .accessibilityElement(children: .contain)
        .accessibilityLabel(accessibilityTitle)
        .onAppear { uses = SpatialMotion.count(motionKey) }
    }

    private func select(_ value: Value) {
        guard value != selection else { return }
        uses = SpatialMotion.record(motionKey)
        SoundEffects.play(.tick)
        withAnimation(SpatialMotion.animation(reduceMotion, uses: uses)) { selection = value }
    }
}

struct SpatialToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        SpatialToggleRow(isOn: configuration.$isOn, label: configuration.label)
    }
}

private struct SpatialToggleRow<Label: View>: View {
    @Binding var isOn: Bool
    let label: Label
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.isEnabled) private var isEnabled
    @State private var squash = false
    @State private var uses = 0

    var body: some View {
        Button { change(to: !isOn) } label: {
            HStack {
                label
                    .foregroundStyle(.primary)
                Spacer()
                ZStack(alignment: isOn ? .trailing : .leading) {
                    Capsule().fill(isOn ? Theme.blue : Theme.raised)
                    Circle().fill(.white)
                        .frame(width: 25, height: 25)
                        .scaleEffect(x: squash && !reduceMotion ? 1.11 : 1, y: squash && !reduceMotion ? 0.89 : 1)
                        .padding(3)
                }
                .frame(width: 51, height: 31)
                .frame(minHeight: SpatialMotion.touchTarget)
                .opacity(isEnabled ? 1 : 0.45)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .task(id: isOn) {
            guard !reduceMotion, uses > 0, uses < 7 else { squash = false; return }
            withAnimation(.easeOut(duration: 0.07)) { squash = true }
            try? await Task.sleep(for: .milliseconds(75))
            guard !Task.isCancelled else { return }
            withAnimation(.smooth(duration: 0.15)) { squash = false }
        }
        .onChange(of: reduceMotion) { _, reduced in if reduced { squash = false } }
        .accessibilityRepresentation {
            Toggle(isOn: Binding(get: { isOn }, set: { change(to: $0) })) { label }
                .toggleStyle(.switch)
        }
    }

    private func change(to value: Bool) {
        guard value != isOn else { return }
        uses = min(8, uses + 1)
        withAnimation(SpatialMotion.animation(reduceMotion, uses: uses, base: 0.24)) { isOn = value }
        SoundEffects.play(value ? .rise : .fall)
    }
}

// The placeholder takes exactly the same layout space as its incoming data.
struct SpatialSkeletonRow: View {
    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 12).frame(width: 44, height: 44)
            VStack(alignment: .leading, spacing: 8) {
                Capsule().frame(width: 110, height: 12)
                Capsule().frame(width: 72, height: 9)
            }
            Spacer()
            Capsule().frame(width: 58, height: 26)
        }
        .foregroundStyle(Theme.hairline)
        .padding(.horizontal, 12)
        .padding(.vertical, 11)
        .accessibilityHidden(true)
    }
}

// Same button footprint during work. Unknown duration is indeterminate, never
// represented as a guessed percentage.
struct SpatialProgressAction: View {
    let title: String
    let working: Bool
    var disabled = false
    let action: () -> Void
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var uses = 0

    var body: some View {
        Button {
            uses = min(8, uses + 1)
            action()
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: Theme.controlRadius)
                    .fill(working ? Theme.control : Theme.blue)
                if working {
                    GeometryReader { proxy in
                        if reduceMotion {
                            Capsule().fill(Theme.accent.opacity(0.25))
                                .frame(width: proxy.size.width * 0.3)
                                .frame(maxWidth: .infinity)
                        } else {
                            TimelineView(.animation) { context in
                                let fraction = context.date.timeIntervalSinceReferenceDate.truncatingRemainder(dividingBy: 1.2) / 1.2
                                let width = proxy.size.width
                                Capsule().fill(Theme.accent.opacity(0.34))
                                    .frame(width: width * 0.3)
                                    .offset(x: CGFloat(fraction) * width * 1.3 - width * 0.3)
                            }
                        }
                    }.accessibilityHidden(true)
                    HStack(spacing: 8) {
                        ProgressView().tint(.white).controlSize(.small)
                        Text(title)
                    }.transition(SpatialMotion.iconSwap(reduceMotion))
                } else {
                    Text(title).transition(SpatialMotion.iconSwap(reduceMotion))
                }
            }
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(.white)
            .frame(minHeight: 52)
            .clipShape(RoundedRectangle(cornerRadius: Theme.controlRadius))
            .contentShape(Rectangle())
        }
        .buttonStyle(SpatialPlainButtonStyle())
        .disabled(disabled || working)
        .opacity(disabled && !working ? 0.45 : 1)
        .animation(SpatialMotion.animation(reduceMotion, uses: uses), value: working)
        .accessibilityLabel(title)
        .accessibilityValue(working ? L("Loading…") : "")
    }
}

// Tap for the system confirmation, or hold to confirm directly. VoiceOver
// and Switch Control always retain the ordinary confirmation route.
struct SpatialHoldConfirmation: View {
    let title: String
    let message: String
    let action: () -> Void
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var filled = false
    @State private var confirming = false
    @State private var committed = false

    var body: some View {
        HStack(spacing: 8) {
            Text(title).foregroundStyle(Theme.negative)
            Spacer()
            Text("Hold to confirm").font(.caption).foregroundStyle(.secondary)
        }
        .frame(minHeight: SpatialMotion.touchTarget)
        .padding(.horizontal, 8)
        .background(alignment: .leading) {
            GeometryReader { proxy in
                RoundedRectangle(cornerRadius: 8)
                    .fill(Theme.negative.opacity(0.17))
                    .frame(width: filled ? proxy.size.width : 0)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture { if !committed { confirming = true } }
        .onLongPressGesture(minimumDuration: 0.75, maximumDistance: 16) {
            guard !committed else { return }
            committed = true
            confirming = false
            action()
        } onPressingChanged: { value in
            withAnimation(reduceMotion ? nil : value ? .linear(duration: 0.75) : .easeOut(duration: 0.12)) {
                filled = value
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(title)
        .accessibilityAddTraits(.isButton)
        .accessibilityAction { if !committed { confirming = true } }
        .alert(title, isPresented: $confirming) {
            Button(L("Cancel"), role: .cancel) {}
            Button(L("Delete"), role: .destructive) {
                guard !committed else { return }
                committed = true
                action()
            }
        } message: { Text(message) }
    }
}

// A visible confirmation stays briefly even when the operation is immediate.
struct SpatialCopyButton: View {
    let title: String
    let value: String
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var copied = false
    @State private var copyGeneration = 0
    var body: some View {
        Button {
            UIPasteboard.general.string = value
            copied = true
            copyGeneration += 1
        } label: {
            HStack(spacing: 8) {
                SpatialIcon(symbol: copied ? "checkmark.circle.fill" : "doc.on.doc")
                Text(copied ? "Copied" : title)
            }
            .foregroundStyle(copied ? Theme.positive : Theme.accent)
            .frame(minHeight: SpatialMotion.touchTarget)
            .contentShape(Rectangle())
        }
        .buttonStyle(SpatialPlainButtonStyle())
        .task(id: copyGeneration) {
            guard copied else { return }
            try? await Task.sleep(for: .milliseconds(850))
            guard !Task.isCancelled else { return }
            withAnimation(SpatialMotion.animation(reduceMotion, base: 0.18)) { copied = false }
        }
        .accessibilityLabel(copied ? "Copied" : title)
    }
}
