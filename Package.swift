// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "PenNav-iOS-Package",
    platforms: [
        // --- BEGIN PLATFORMS ---
        .iOS("15.0"),
        // --- END PLATFORMS ---
    ],
    products: [
        // --- BEGIN PRODUCTS ---
        .library(
            name: "PenNav",
            targets: ["PenNav"]
        ),
        .library(
            name: "PenNavRoaming",
            targets: ["PenNavRoaming"]
        ),
        // --- END PRODUCTS ---
    ],
    targets: [
        // --- BEGIN BINARY TARGETS ---
        .binaryTarget(
            name: "_MapboxNavigationHelpers",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850432365.zip",
            checksum: "5a80c1611f02b2f51fd859907ccae4fe09f7b1066362e2e21c4318bd80282e53"
        ),
        .binaryTarget(
            name: "_MapboxNavigationLocalization",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850432368.zip",
            checksum: "b0200fa3a4efcbe1b894417cf7c35a4a258a5434983e0d000a4fc3f19b82cdff"
        ),
        .binaryTarget(
            name: "libnav_mb",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850432364.zip",
            checksum: "1ac8a9cb5a0716ad7c2a038116ca613ac39bc220612b083416230247bafd41a8"
        ),
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850432383.zip",
            checksum: "a45db98487bbcbfbea3edcc65c3275b613e53a64261cda9c0edcddbd6f6c1452"
        ),
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850432367.zip",
            checksum: "439b4f21526d259ee0082c1c0fa70c321320a9d27213cdc4058c0ff654363bdc"
        ),
        .binaryTarget(
            name: "MapboxDirections",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850432603.zip",
            checksum: "3d5f2011e0c91a1baaa7a13390a8dedbde5dd5862b3f436482666e45940b74d6"
        ),
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850432635.zip",
            checksum: "bbb16dfa382459d6e29b3b46ddc7674bc1a071ab923c62ca0e7049b89e57d578"
        ),
        .binaryTarget(
            name: "MapboxNavigationCore",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850432642.zip",
            checksum: "835f031cab928c3a4ed18d1c0153009b83a3cd554830d7c25bb623d045621c28"
        ),
        .binaryTarget(
            name: "MapboxNavigationNative",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850432930.zip",
            checksum: "9783c2b0260b0d366cc4c9079e206a876e3a435e6ea233c34ca50876f21394a3"
        ),
        .binaryTarget(
            name: "MapboxNavigationUIKit",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850433279.zip",
            checksum: "12807219b7735661cb2dc8f55c0990414450db61446120f09ccadad15791e7d1"
        ),
        .binaryTarget(
            name: "pe_logic",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850433785.zip",
            checksum: "cba67e3202710a2bbf22936665b1afd1fa3145df7faa72c531283f263268a040"
        ),
        .binaryTarget(
            name: "Penguin",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850433809.zip",
            checksum: "4bd092b57516a90c125a8192f88ab01d0dd5608e36656126848765da0e4eeed0"
        ),
        .binaryTarget(
            name: "PenguinINRenderer",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850433953.zip",
            checksum: "f3b05a2ee18bcc6cc2e6302cc80fb05d831ae8aa807e55620b6d633a4e93391f"
        ),
        .binaryTarget(
            name: "PenNavUI",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850434041.zip",
            checksum: "fef216ef554d73c7f06b4dbc72960b746e19580b55b659180040f289c0692148"
        ),
        .binaryTarget(
            name: "Turf",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850434086.zip",
            checksum: "ad2603b7bc6ba2a3ee290fd1b14728a547649f307477d0148821b598331fb991"
        ),
        // --- END BINARY TARGETS ---
        // --- BEGIN TARGETS ---
        .target(
            name: "PenNav",
            dependencies: [
                "MapboxCommon",
                "MapboxCoreMaps",
                "MapboxMaps",
                "pe_logic",
                "Penguin",
                "PenguinINRenderer",
                "PenNavUI",
                "Turf"
            ]
        ),
        .target(
            name: "PenNavRoaming",
            dependencies: [
                "_MapboxNavigationHelpers",
                "_MapboxNavigationLocalization",
                "libnav_mb",
                "MapboxDirections",
                "MapboxNavigationCore",
                "MapboxNavigationNative",
                "MapboxNavigationUIKit"
            ]
        ),
        // --- END TARGETS ---
    ]
)
