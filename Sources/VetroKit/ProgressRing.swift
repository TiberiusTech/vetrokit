import SwiftUI

/// Circular progress indicator with a soft track and a gradient arc.
/// `value` is expected in 0...1 and gets clamped, because at some point
/// I passed 87 instead of 0.87 and stared at a full ring for ten minutes.
public struct ProgressRing: View {
    private let value: Double
    private let lineWidth: CGFloat
    private let tint: Color

    public init(value: Double, lineWidth: CGFloat = 10, tint: Color = .cyan) {
        self.value = min(max(value, 0), 1)
        self.lineWidth = lineWidth
        self.tint = tint
    }

    public var body: some View {
        ZStack {
            Circle()
                .stroke(Color.white.opacity(0.10), lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: value)
                .stroke(
                    AngularGradient(
                        colors: [tint.opacity(0.5), tint],
                        center: .center,
                        startAngle: .degrees(0),
                        endAngle: .degrees(360 * value)
                    ),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.spring(duration: 0.6), value: value)
        }
    }
}
