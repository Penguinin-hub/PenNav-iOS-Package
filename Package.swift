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
        // --- END PRODUCTS ---
    ],
    targets: [
        // --- BEGIN BINARY TARGETS ---
        .binaryTarget(
            name: "MapboxCommon",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850450051.zip",
            checksum: "8091c9b629205cc4e2fd81703bbcb40cb74048e26d46fa49b23afa94ef9db801"
        ),
        .binaryTarget(
            name: "MapboxCoreMaps",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850450053.zip",
            checksum: "1ec7fe09674b1516ae98eae7c153ab22f1bba0e83e214886a2a92dc57a55d75c"
        ),
        .binaryTarget(
            name: "MapboxMaps",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850450055.zip",
            checksum: "d8624a9afb1a18715d53a6b065c4fae641816d2844829d92415ff852a9115609"
        ),
        .binaryTarget(
            name: "pe_logic",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850450052.zip",
            checksum: "e7e18e8595c779d444dba4c0a0d80f17d12a5a46a82cd45f6720f5d7b43ff107"
        ),
        .binaryTarget(
            name: "Penguin",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850450048.zip",
            checksum: "78b98c0d8f53c02618037f6c514feeb08fbfa10c5062cb7e5ba9825ed1876090"
        ),
        .binaryTarget(
            name: "PenguinINRenderer",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850450647.zip",
            checksum: "ac5dd3c95e9a66899391ccd8d5baaf2bb88acce4a9eb3756a513dc1d9e427510"
        ),
        .binaryTarget(
            name: "PenNavUI",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850450850.zip",
            checksum: "06727e2f6c7a9d4c6ab0e5023da6eb70934b7578a7cdf0325dda3a783feb6ea3"
        ),
        .binaryTarget(
            name: "Turf",
            url: "https://api.github.com/repos/Penguinin-hub/PenNav-iOS-Package/releases/assets/850451002.zip",
            checksum: "689cf9767cc9f357a5604bf422e959576c99be0c8cda5b9e819b4d15441a5efd"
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
        // --- END TARGETS ---
    ]
)
