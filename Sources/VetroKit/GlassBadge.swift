import SwiftUI

/// Small tinted capsule for statuses and tags.
///
///     GlassBadge("Ready", tint: .green)
public struct GlassBadge: View {
    private let text: String
    private let tint: Color

    public init(_ text: String, tint: Color = .cyan) {
        self.text = text
        self.tint = tint
    }

    public var body: some View {
        Text(text)
            .font(.caption.bold())
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(tint.opacity(0.16), in: Capsule())
            .overlay(Capsule().stroke(tint.opacity(0.35)))
            .foregroundStyle(tint)
    }
}
