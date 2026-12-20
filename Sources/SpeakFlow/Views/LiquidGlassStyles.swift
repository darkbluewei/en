import SwiftUI

// MARK: - Ambient Native Background
struct AmbientCanvasBackground: View {
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        ZStack {
            Color(nsColor: .windowBackgroundColor)
            RadialGradient(
                colors: [Color.accentColor.opacity(colorScheme == .dark ? 0.14 : 0.08), Color.clear],
                center: .topLeading, startRadius: 20, endRadius: 560
            )
            RadialGradient(
                colors: [Color.purple.opacity(colorScheme == .dark ? 0.10 : 0.05), Color.clear],
                center: .bottomTrailing, startRadius: 20, endRadius: 560
            )
        }
        .ignoresSafeArea()
    }
}

// MARK: - Universal Click-to-Speak Components
/// Clicking any English word/phrase immediately speaks it with hover feedback & context menu for slow/UK/US.
struct SpeakableText: View {
    let text: String
    var font: Font = .body
    var color: Color = .primary
    var showIcon: Bool = true
    var alignment: TextAlignment = .leading

    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService
    @State private var isHovered = false

    var body: some View {
        Button {
            speech.speak(text, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
        } label: {
            HStack(alignment: .firstTextBaseline, spacing: 5) {
                Text(text)
                    .font(font)
                    .foregroundStyle(isHovered ? Color.accentColor : color)
                    .underline(isHovered, color: Color.accentColor.opacity(0.45))
                    .multilineTextAlignment(alignment)
                if showIcon {
                    Image(systemName: isHovered ? "speaker.wave.2.fill" : "speaker.wave.1")
                        .font(.caption2)
                        .foregroundStyle(isHovered ? Color.accentColor : Color.secondary.opacity(0.55))
                }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .onHover { isHovered = $0 }
        .help("点击朗读（右键可选慢速或英/美音）")
        .contextMenu {
            Button("美音朗读 (US)") { speech.speak(text, accent: "en-US", rate: store.aiConfig.speechRate) }
            Button("英音朗读 (UK)") { speech.speak(text, accent: "en-GB", rate: store.aiConfig.speechRate) }
            Button("慢速跟读 (0.34)") { speech.speakSlowly(text, accent: store.aiConfig.preferredAccent) }
        }
    }
}

/// Clickable capsule chip for synonyms, antonyms, related words
struct SpeakableChip: View {
    let text: String
    var subtitle: String? = nil
    var tint: Color = .accentColor

    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService
    @State private var isHovered = false

    var body: some View {
        Button {
            speech.speak(text, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
        } label: {
            HStack(spacing: 5) {
                Image(systemName: isHovered ? "speaker.wave.2.fill" : "speaker.wave.1")
                    .font(.caption2)
                Text(text)
                    .font(.callout.weight(.semibold))
                if let sub = subtitle, !sub.isEmpty {
                    Text(sub)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(tint.opacity(isHovered ? 0.22 : 0.12), in: Capsule())
            .overlay(Capsule().stroke(tint.opacity(isHovered ? 0.55 : 0.2), lineWidth: 0.9))
            .foregroundStyle(isHovered ? tint : Color.primary)
            .scaleEffect(isHovered ? 1.03 : 1.0)
            .animation(.easeOut(duration: 0.12), value: isHovered)
        }
        .buttonStyle(.plain)
        .onHover { isHovered = $0 }
        .help("点击朗读「\(text)」")
    }
}

// MARK: - Liquid Glass View Modifiers
extension View {
    @ViewBuilder
    func sfGlassCapsule(tint: Color? = nil, interactive: Bool = true) -> some View {
        if #available(macOS 26.0, *) {
            if let tint = tint {
                self.glassEffect(
                    interactive ? .regular.tint(tint).interactive() : .regular.tint(tint),
                    in: Capsule()
                )
            } else {
                self.glassEffect(
                    interactive ? .regular.interactive() : .regular,
                    in: Capsule()
                )
            }
        } else {
            self.background((tint ?? Color.accentColor).opacity(0.14), in: Capsule())
                .overlay(Capsule().stroke(Color.primary.opacity(0.10), lineWidth: 0.75))
        }
    }

    @ViewBuilder
    func sfGlassButton(prominent: Bool = false) -> some View {
        if #available(macOS 26.0, *) {
            if prominent { self.buttonStyle(.glassProminent) }
            else { self.buttonStyle(.glass) }
        } else {
            if prominent { self.buttonStyle(.borderedProminent) }
            else { self.buttonStyle(.bordered) }
        }
    }

    func sfHoverCard(cornerRadius: CGFloat = 16, tint: Color = .accentColor) -> some View {
        modifier(HoverCardModifier(cornerRadius: cornerRadius, tint: tint))
    }
}

private struct HoverCardModifier: ViewModifier {
    let cornerRadius: CGFloat
    let tint: Color
    @State private var isHovered = false

    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(.regularMaterial)
                    .opacity(isHovered ? 1.0 : 0.88)
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(isHovered ? tint.opacity(0.45) : Color.primary.opacity(0.08), lineWidth: isHovered ? 1.2 : 0.75)
            )
            .shadow(color: Color.black.opacity(isHovered ? 0.11 : 0.04), radius: isHovered ? 14 : 6, y: isHovered ? 6 : 2)
            .scaleEffect(isHovered ? 1.01 : 1.0)
            .animation(.easeOut(duration: 0.15), value: isHovered)
            .onHover { isHovered = $0 }
    }
}

struct SidebarMenuRow: View {
    let tab: AppTab
    let isSelected: Bool
    let badge: String?
    @State private var isHovered = false

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: tab.icon)
                .font(.system(size: 13, weight: isSelected ? .semibold : .medium))
                .foregroundStyle(isSelected ? Color.accentColor : (isHovered ? Color.primary : Color.secondary))
                .frame(width: 20)
                .scaleEffect(isHovered && !isSelected ? 1.08 : 1.0)

            Text(tab.rawValue)
                .font(.system(size: 13, weight: isSelected ? .semibold : .regular))
                .foregroundStyle(isSelected || isHovered ? Color.primary : Color.primary.opacity(0.88))

            Spacer()

            if let badge = badge {
                Text(badge)
                    .font(.system(size: 10, weight: .semibold, design: .rounded))
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(
                        (isSelected ? Color.accentColor : Color.secondary)
                            .opacity(isSelected ? 0.22 : (isHovered ? 0.18 : 0.12)),
                        in: Capsule()
                    )
                    .foregroundStyle(isSelected ? Color.accentColor : Color.secondary)
            }
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 5)
        .background(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(isHovered && !isSelected ? Color.primary.opacity(0.08) : Color.clear)
        )
        .contentShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .animation(.easeOut(duration: 0.14), value: isHovered)
        .onHover { isHovered = $0 }
    }
}

struct StatusGlassPill: View {
    let icon: String
    let value: String
    let tint: Color

    var body: some View {
        HStack(spacing: 5) {
            Image(systemName: icon)
                .font(.caption.weight(.semibold))
                .foregroundStyle(tint)
            Text(value)
                .font(.caption.weight(.semibold).monospacedDigit())
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 5)
        .sfGlassCapsule(tint: tint.opacity(0.18), interactive: true)
    }
}

struct FlowChipsLayout: Layout {
    var spacing: CGFloat = 8
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        var x: CGFloat = 0, y: CGFloat = 0, rowH: CGFloat = 0
        for s in subviews {
            let sz = s.sizeThatFits(.unspecified)
            if x + sz.width > maxWidth && x > 0 { x = 0; y += rowH + spacing; rowH = 0 }
            x += sz.width + spacing; rowH = max(rowH, sz.height)
        }
        return CGSize(width: maxWidth, height: y + rowH)
    }
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX, y = bounds.minY, rowH: CGFloat = 0
        for s in subviews {
            let sz = s.sizeThatFits(.unspecified)
            if x + sz.width > bounds.maxX && x > bounds.minX { x = bounds.minX; y += rowH + spacing; rowH = 0 }
            s.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(sz))
            x += sz.width + spacing; rowH = max(rowH, sz.height)
        }
    }
}
