# VetroKit

The glass-style SwiftUI components I kept copy-pasting between my apps,
finally extracted into one small package. *Vetro* is Italian for glass.

Every dark-themed app I ship ends up with the same handful of pieces: a
translucent card, a tinted badge, a progress ring, a capsule button. After
the third time I copied `AppTheme.swift` from one project to another and
then fixed the same bug in only one of them, I made this.

## What's inside

| Component | What it is |
|---|---|
| `GlassCard` / `.vetroGlass()` | the base translucent surface, as container or modifier |
| `GlassBadge` | tinted capsule for statuses and tags |
| `ProgressRing` | circular progress with a gradient arc, animated |
| `GlassButtonStyle` | matching button style (`.buttonStyle(.vetroGlass)`) |
| `VetroTheme` | the shared constants + the dark background gradient |

That's it. Five files. It's not a design system, it's a shared drawer.

## Usage

```swift
import VetroKit

ZStack {
    VetroTheme.background   // glass needs a dark backdrop

    GlassCard {
        HStack {
            ProgressRing(value: 0.72)
                .frame(width: 72, height: 72)
            GlassBadge("On track", tint: .green)
            Button("Details") { }
                .buttonStyle(.vetroGlass)
        }
    }
}
```

There's a `DemoView` in the sources with a `#Preview` showing everything
at once — open the package in Xcode and look at the canvas.

## Requirements

iOS 17 / macOS 14, Swift 5.9. No dependencies.

Add it with Swift Package Manager:

```swift
.package(url: "https://github.com/TiberiusTech/vetrokit", from: "0.1.0")
```

## Design notes

- one corner radius, one surface fill, one stroke — consistency comes
  from having fewer knobs, not more
- `ProgressRing` clamps its value to 0...1 because I once passed 87
  instead of 0.87 and lost ten minutes to a full ring
- everything takes a `tint` so it fits whatever accent color your app
  already has

MIT license.
