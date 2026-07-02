import SwiftUI

/// Button style matching the glass surfaces. Presses scale down slightly
/// instead of changing color — feels better on the dark backgrounds this
/// kit is meant for.
public struct GlassButtonStyle: ButtonStyle {
    private let tint: Color

    public init(tint: Color = .cyan) {
        self.tint = tint
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.body.weight(.semibold))
            .padding(.horizontal, 18)
            .padding(.vertical, 12)
            .background(tint.opacity(0.18), in: Capsule())
            .overlay(Capsule().stroke(tint.opacity(0.4)))
            .foregroundStyle(tint)
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

public extension ButtonStyle where Self == GlassButtonStyle {
    static var vetroGlass: GlassButtonStyle { GlassButtonStyle() }

    static func vetroGlass(tint: Color) -> GlassButtonStyle {
        GlassButtonStyle(tint: tint)
    }
}
