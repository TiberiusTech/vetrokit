import SwiftUI

/// Shared constants for the kit. Kept deliberately small: a background
/// gradient, the fill/stroke used by every glass surface, and one corner
/// radius so the components look like they belong together.
public enum VetroTheme {

    public static let cornerRadius: CGFloat = 22

    public static let surfaceFill = Color.white.opacity(0.08)
    public static let surfaceStroke = Color.white.opacity(0.14)

    /// The dark backdrop the glass effect needs to be visible.
    /// Put this behind your content — glass on white is just gray.
    public static var background: some View {
        LinearGradient(
            colors: [
                Color(red: 0.05, green: 0.06, blue: 0.12),
                Color(red: 0.09, green: 0.10, blue: 0.20)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}
