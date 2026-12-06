// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "foundation-extensions",
    platforms: [
        .iOS(.v27),
        .macOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Foundation Extensions", targets: ["Foundation Extensions"]),
        .library(
            name: "Foundation Extensions Foundation Integration",
            targets: ["Foundation Extensions Foundation Integration"]
        ),
    ],
    targets: [
        .target(name: "Foundation Extensions"),
        .target(name: "Foundation Extensions Foundation Integration"),
        .testTarget(
            name: "Foundation Extensions Tests",
            dependencies: [.target(name: "Foundation Extensions")]
        ),
        .testTarget(
            name: "Foundation Extensions Foundation Integration Tests",
            dependencies: [.target(name: "Foundation Extensions Foundation Integration")]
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
