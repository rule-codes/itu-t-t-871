// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "itu-t-t-871",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ITU T T 871", targets: ["ITU T T 871"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/itu-r-bt-601", branch: "main"),
        .package(url: "https://github.com/rule-codes/itu-t-t-81", branch: "main"),
    ],
    targets: [
        .target(
            name: "ITU T T 871",
            dependencies: [
                .product(name: "ITU R BT 601", package: "itu-r-bt-601"),
                .product(name: "ITU T T 81", package: "itu-t-t-81"),
            ]
        ),
        .testTarget(
            name: "ITU T T 871 Tests",
            dependencies: [
                .target(name: "ITU T T 871")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
