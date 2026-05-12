// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

// Release version: 4.0.9

import PackageDescription

let package = Package(
    name: "IDKit",
    platforms: [
        .iOS(.v15),
        .macOS(.v12)
    ],
    products: [
        .library(
            name: "IDKit",
            targets: ["IDKit"])
    ],
    targets: [
        .binaryTarget(
            name: "idkitFFI",
            url: "https://github.com/worldcoin/idkit-swift/releases/download/4.0.9/IDKitFFI.xcframework.zip",
            checksum: "cac2f904b71177c450f471133750a22161fb03b99eb3eea15d90fe3e66667492"
        ),
        // System-library shim that provides the idkit_coreFFI C module map.
        // Xcode 26 explicit-module-build mode fails to propagate binary-target
        // module maps to Swift dependents; this target forces the correct
        // -fmodule-map-file flag through SPM's official mechanism.
        // See upstream PR worldcoin/idkit-swift#37.
        .systemLibrary(
            name: "idkit_coreFFI",
            path: "Sources/IDKit/Generated"
        ),
        .target(
            name: "IDKit",
            dependencies: [
                "idkitFFI",
                "idkit_coreFFI"
            ],
            path: "Sources/IDKit",
            exclude: [
                "Generated/idkit_coreFFI.h",
                "Generated/idkit_coreFFI.modulemap",
                "Generated/module.modulemap"
            ]
        )
    ]
)
