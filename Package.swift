// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "VetroKit",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "VetroKit", targets: ["VetroKit"])
    ],
    targets: [
        .target(name: "VetroKit", path: "Sources/VetroKit")
    ]
)
