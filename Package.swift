// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Pinger",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "PingerCore", targets: ["PingerCore"]),
        .executable(name: "PingerApp", targets: ["PingerApp"]),
    ],
    targets: [
        .target(
            name: "PingerCore",
            path: "Sources/PingerCore"
        ),
        .executableTarget(
            name: "PingerApp",
            dependencies: ["PingerCore"],
            path: "Sources/PingerApp"
        ),
        .testTarget(
            name: "PingerCoreTests",
            dependencies: ["PingerCore"],
            path: "Tests/PingerCoreTests"
        ),
    ]
)
