// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "pdf-html-render",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "PDF HTML Render", targets: ["PDF HTML Render"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/html-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-html", branch: "main"),
        .package(url: "https://github.com/rule-codes/pdf-render", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/copy-on-write",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/css", branch: "main"),
        .package(url: "https://github.com/rule-codes/css-html-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-32000", branch: "main"),
        .package(url: "https://github.com/rule-codes/iec-61966", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-css", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/layout",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/dictionary",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/stack",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/property",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/standard-library-extensions",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ownership",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/hash-table",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/byte",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/buffer", branch: "main", traits: ["Linear", "Ring", "Sharing"]),
        .package(url: "https://github.com/rule-codes/memory", branch: "main", traits: ["Cursor", "Lock", "Map", "Shared", "MemoryAllocatorArena", "MemoryInline", "MemorySmall"]),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Generational", "Memory"]),
        .package(url: "https://github.com/rule-codes/store", branch: "main"),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Serializer"]),
        .package(url: "https://github.com/rule-codes/renderer", branch: "main", traits: ["Byte"]),
        .package(url: "https://github.com/rule-codes/direction", branch: "main"),
        .package(url: "https://github.com/rule-codes/space", branch: "main"),
        .package(url: "https://github.com/rule-codes/geometry", branch: "main"),
    ],
    targets: [
        .target(
            name: "PDF HTML Render",
            dependencies: [
                .product(name: "HTML Render", package: "html-render"),
                .product(name: "PDF Render", package: "pdf-render"),
                .product(name: "Copy on Write", package: "copy-on-write"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "CSS", package: "css"),
                .product(name: "CSS HTML Rendering", package: "css-html-render"),
                .product(name: "ISO 32000", package: "iso-32000"),
                .product(name: "IEC 61966", package: "iec-61966"),
                .product(name: "Renderer Document", package: "renderer"),
                .product(name: "W3C CSS Fonts", package: "w3c-css"),
                .product(name: "W3C CSS Text", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "WHATWG HTML", package: "whatwg-html"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "Layout", package: "layout"),
                .product(name: "Direction", package: "direction"),
                .product(name: "Dictionary", package: "dictionary"),
                .product(name: "Dictionary Ordered", package: "dictionary"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Stack", package: "stack"),
                .product(name: "Property", package: "property"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Buffer Sharing", package: "buffer"),
                .product(name: "Hash Table Indexed", package: "hash-table"),
                .product(name: "Buffer Linear", package: "buffer"),
                .product(name: "Buffer", package: "buffer"),
                .product(name: "Buffer Ring", package: "buffer"),
                .product(name: "Memory", package: "memory"),
                .product(name: "Storage", package: "storage"),
                .product(name: "Store", package: "store"),
                .product(name: "Space", package: "space"),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "Renderer", package: "renderer"),
            ]
        ),
        .testTarget(
            name: "PDF HTML Render Tests",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .target(name: "PDF HTML Render"),
                .product(name: "HTML Render", package: "html-render"),
                .product(name: "Renderer Document", package: "renderer"),
                .product(name: "Binary", package: "binary"),
                .product(name: "CSS", package: "css"),
                .product(name: "PDF Render", package: "pdf-render"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Renderer", package: "renderer"),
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
