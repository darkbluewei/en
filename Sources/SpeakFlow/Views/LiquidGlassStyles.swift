import SwiftUI

// MARK: - Ambient Native Background (gives Liquid Glass sidebar & toolbars real light to refract)
struct AmbientCanvasBackground: View {
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        ZStack {
            Color(nsColor: .windowBackgroundColor)

            // Subtle ambient gradients inspired by macOS 26/27 wallpapers
            RadialGradient(
                colors: [
                    Color.accentColor.opacity(colorScheme == .dark ? 0.14 : 0.08),
                    Color.clear
                ],
                center: .topLeading,
                startRadius: 20,
                endRadius: 520
            )

            RadialGradient(
                colors: [
                    Color.purple.opacity(colorScheme == .dark ? 0.10 : 0.05),
                    Color.clear
                ],
                center: .bottomTrailing,
                startRadius: 20,
                endRadius: 520
            )
        }
        .ignoresSafeArea()
    }
}

// MARK: - Liquid Glass View Modifiers (macOS 26/27 native + graceful macOS 14/15 fallback)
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
            self.background(
                (tint ?? Color.accentColor).opacity(0.14),
                in: Capsule()
            )
            .overlay(Capsule().stroke(Color.primary.opacity(0.10), lineWidth: 0.75))
        }
    }

    @ViewBuilder
    func sfGlassRounded(cornerRadius: CGFloat = 16, interactive: Bool = false) -> some View {
        if #available(macOS 26.0, *) {
            self.glassEffect(
                interactive ? .regular.interactive() : .regular,
                in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            )
        } else {
            self.background(.regularMaterial, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .stroke(Color.primary.opacity(0.08), lineWidth: 0.8)
                )
        }
    }

    @ViewBuilder
    func sfGlassButton(prominent: Bool = false) -> some View {
        if #available(macOS 26.0, *) {
            if prominent {
                self.buttonStyle(.glassProminent)
            } else {
                self.buttonStyle(.glass)
            }
        } else {
            if prominent {
                self.buttonStyle(.borderedProminent)
            } else {
                self.buttonStyle(.bordered)
            }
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
                    .opacity(isHovered ? 1.0 : 0.86)
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(isHovered ? tint.opacity(0.45) : Color.primary.opacity(0.08), lineWidth: isHovered ? 1.2 : 0.75)
            )
            .shadow(color: .black.opacity(isHovered ? 0.12 : 0.04), radius: isHovered ? 14 : 6, y: isHovered ? 6 : 2)
            .scaleEffect(isHovered ? 1.012 : 1.0)
            .animation(.easeOut(duration: 0.16), value: isHovered)
            .onHover { hovering in
                isHovered = hovering
            }
    }
}

// MARK: - Native Sidebar Row with Responsive Hover Highlight
struct SidebarMenuRow: View {
    let tab: AppTab
    let isSelected: Bool
    let badge: String?

    @State private var isHovered = false

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: tab.icon)
                .font(.system(size: 13, weight: isSelected ? .semibold : .medium))
                .foregroundStyle(isSelected ? Color.accentColor : (isHovered ? .primary : .secondary))
                .frame(width: 20)
                .scaleEffect(isHovered && !isSelected ? 1.08 : 1.0)

            Text(tab.rawValue)
                .font(.system(size: 13, weight: isSelected ? .semibold : .regular))
                .foregroundStyle(isSelected ? .primary : (isHovered ? .primary : .primary.opacity(0.88)))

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
                    .foregroundStyle(isSelected ? Color.accentColor : .secondary)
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
        .onHover { hovering in
            isHovered = hovering
        }
    }
}

// MARK: - Liquid Glass Floating Status Strip (Toolbar companion)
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
