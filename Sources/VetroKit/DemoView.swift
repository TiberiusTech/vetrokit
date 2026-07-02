import SwiftUI

// Not part of the public API — this is the preview I use while working
// on the components. Run it from Xcode's canvas.
struct DemoView: View {
    @State private var progress = 0.72

    var body: some View {
        ZStack {
            VetroTheme.background
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {

                    GlassCard {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("GlassCard").font(.headline)
                            Text("The base surface everything else sits on.")
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    GlassCard {
                        HStack(spacing: 8) {
                            GlassBadge("Ready", tint: .green)
                            GlassBadge("2 to review", tint: .orange)
                            GlassBadge("Failed", tint: .red)
                            GlassBadge("Info")
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    GlassCard {
                        HStack(spacing: 20) {
                            ProgressRing(value: progress)
                                .frame(width: 72, height: 72)
                            VStack(alignment: .leading, spacing: 10) {
                                Text("ProgressRing").font(.headline)
                                Button("Randomize") {
                                    progress = .random(in: 0.1...1)
                                }
                                .buttonStyle(.vetroGlass)
                            }
                            Spacer()
                        }
                    }
                }
                .padding()
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    DemoView()
}
