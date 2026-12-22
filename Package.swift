// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "InscribedScreen",
    platforms: [
        .iOS(.v27), .macOS(.v27), .macCatalyst(.v27),
        .tvOS(.v27), .watchOS(.v27), .visionOS(.v27),
    ],
    products: [
        .library(name: "InscribedScreen", targets: ["InscribedScreen"]),
    ],
    targets: [
        .target(
            name: "InscribedScreen",
            swiftSettings: [.enableUpcomingFeature("ApproachableConcurrency")]
        ),
        .testTarget(name: "InscribedScreenTests", dependencies: ["InscribedScreen"]),
    ]
)
