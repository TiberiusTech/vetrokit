import SwiftUI

/// The basic glass surface. Use it as a container:
///
///     GlassCard {
///         Text("Hello")
///     }
///
/// or apply the effect to any view with `.vetroGlass()`.
public struct GlassCard<Content: View>: View {
    private let content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        content.vetroGlass()
    }
}

public extension View {
    func vetroGlass(padding: CGFloat = 16) -> some View {
        let shape = RoundedRectangle(cornerRadius: VetroTheme.cornerRadius, style: .continuous)
        return self
            .padding(padding)
            .background(VetroTheme.surfaceFill, in: shape)
            .overlay(shape.stroke(VetroTheme.surfaceStroke))
    }
}
