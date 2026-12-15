// swift-tools-version:6.2

import PackageDescription

let package = Package(
    name: "Langlot",
    platforms: [
        .iOS(.v17),
        .macOS(.v15),
        .tvOS(.v17),
        .watchOS(.v10),
        .visionOS(.v1)
    ],
    products: [
        .library(
            name: "Langlot",
            targets: ["Langlot", "LanglotDependencies"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/LicenseKit/LicenseKit.git",
            .upToNextMajor(from: "2.4.2")
        )
    ],
    targets: [
        .binaryTarget(
            name: "Langlot",
            url: "https://github.com/Kankoda/Langlot-Binaries/releases/download/1.0.0/Langlot.zip",
            checksum: "c268cadf0c05e1ca6f163b5532ba0d7f49f26e6a54596dc1e879949cba102abb"
        ),
        .target(
            name: "LanglotDependencies",
            dependencies: ["LicenseKit"],
            path: "Dependencies",
        )
    ]
)
