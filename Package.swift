// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorShake",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorShake",
            targets: ["CapacitorShakePlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorShakePlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorShakePlugin"),
        .testTarget(
            name: "CapacitorShakePluginTests",
            dependencies: ["CapacitorShakePlugin"],
            path: "ios/Tests/CapacitorShakePluginTests")
    ]
)
