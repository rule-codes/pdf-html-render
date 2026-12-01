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
        .library(name: "PDF HTML Rendering", targets: ["PDF HTML Rendering"]),
        .library(
            name: "PDF HTML Rendering Test Support",
            targets: ["PDF HTML Rendering Test Support"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/html-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/pdf-render", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/copy-on-write",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/css", branch: "main"),
        .package(url: "https://github.com/rule-codes/css-html-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-32000", branch: "main"),
        .package(url: "https://github.com/rule-codes/pdf-standard", branch: "main"),
        .package(url: "https://github.com/rule-codes/renderer-document", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-css", branch: "main"),
        .package(url: "https://github.com/rule-codes/html-standard", branch: "main"),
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
            url: "https://github.com/rule-codes/dictionary-ordered",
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
            url: "https://github.com/rule-codes/ownership-shared",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/hash-table",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/buffer-linear",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/byte",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/buffer", branch: "main"),
        .package(url: "https://github.com/rule-codes/buffer-ring", branch: "main"),
        .package(url: "https://github.com/rule-codes/memory", branch: "main", traits: ["Cursor", "Lock", "Map", "Shared"]),
        .package(url: "https://github.com/rule-codes/memory-allocation", branch: "main", traits: ["MemoryAllocatorArena", "MemoryInline", "MemorySmall"]),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Generational", "Memory"]),
        .package(url: "https://github.com/rule-codes/store", branch: "main"),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main", traits: ["Coder", "Parser", "Serializer"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Carrier", "Map"]),
        .package(url: "https://github.com/rule-codes/ratio", branch: "main", traits: ["Bit", "Difference", "Ordinal"]),
        .package(url: "https://github.com/rule-codes/span", branch: "main", traits: ["Byte", "Iterator"]),
        .package(url: "https://github.com/rule-codes/finite", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/affine", branch: "main", traits: ["Tagged", "Vector"]),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Serializer"]),
        .package(url: "https://github.com/rule-codes/collection", branch: "main", traits: ["Repetition", "Search"]),
        .package(url: "https://github.com/rule-codes/coordinate", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/cyclic", branch: "main", traits: ["Index", "Tagged"]),
        .package(url: "https://github.com/rule-codes/difference", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/displacement", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/formatter", branch: "main", traits: ["Conversions", "Number", "Radix", "Tagged"]),
        .package(url: "https://github.com/rule-codes/geometry", branch: "main", traits: ["Affine"]),
        .package(url: "https://github.com/rule-codes/iterator", branch: "main", traits: ["Repetition", "Search"]),
        .package(
            url: "https://github.com/rule-codes/parser",
            branch: "main",
            traits: ["Always", "Append", "Choice", "Either", "Iterator", "IteratorLeaves", "Map", "Optic", "Pair", "Predicate", "Product", "Repetition", "Skip"]
        ),
        .package(url: "https://github.com/rule-codes/point", branch: "main", traits: ["Affine", "Tagged"]),
        .package(url: "https://github.com/rule-codes/predicate", branch: "main", traits: ["Always"]),
        .package(url: "https://github.com/rule-codes/renderer", branch: "main"),
        .package(url: "https://github.com/rule-codes/serializer", branch: "main", traits: ["Always", "Byte", "Either", "Map", "Optic", "Pair", "Repetition"]),
        .package(url: "https://github.com/rule-codes/text", branch: "main", traits: ["Byte", "Casing"]),
        .package(url: "https://github.com/rule-codes/time", branch: "main", traits: ["Affine"]),
        .package(url: "https://github.com/rule-codes/translation", branch: "main", traits: ["Affine"]),
        .package(url: "https://github.com/rule-codes/direction", branch: "main"),
    ],
    targets: [
        .target(
            name: "PDF HTML Rendering",
            dependencies: [
                .product(name: "HTML Rendering Core", package: "html-render"),
                .product(name: "PDF Rendering", package: "pdf-render"),
                .product(name: "Copy on Write Macro", package: "copy-on-write"),
                .product(name: "CSS", package: "css"),
                .product(name: "CSS HTML Rendering", package: "css-html-render"),
                .product(name: "ISO 32000", package: "iso-32000"),
                .product(name: "PDF Standard", package: "pdf-standard"),
                .product(name: "Renderer Document", package: "renderer-document"),
                .product(name: "W3C CSS Fonts", package: "w3c-css"),
                .product(name: "W3C CSS Text", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "HTML Standard", package: "html-standard"),
                .product(name: "RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "Layout", package: "layout"),
                .product(name: "Direction", package: "direction"),
                .product(name: "Dictionary", package: "dictionary"),
                .product(
                    name: "Dictionary Ordered",
                    package: "dictionary-ordered"
                ),
                .product(name: "Dictionary Ordered Primitive", package: "dictionary-ordered"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Stack", package: "stack"),
                .product(name: "Property", package: "property"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Ownership Shared Primitive", package: "ownership-shared"),
                .product(name: "Hash Indexed Primitive", package: "hash-table"),
                .product(name: "Buffer Linear Primitive", package: "buffer-linear"),
                .product(name: "Buffer", package: "buffer"),
                .product(name: "Buffer Linear Bounded Primitive", package: "buffer-linear"),
                .product(name: "Buffer Ring Primitive", package: "buffer-ring"),
                .product(name: "Memory Allocator Pool", package: "memory-allocation"),
                .product(name: "Memory Pool", package: "memory-allocation"),
                .product(name: "Memory Allocator", package: "memory-allocation"),
                .product(name: "Memory", package: "memory"),
                .product(name: "Storage", package: "storage"),
                .product(name: "Store", package: "store"),
            ]
        ),
        .target(
            name: "PDF HTML Rendering Test Support",
            dependencies: [
                .target(name: "PDF HTML Rendering"),
                .product(name: "HTML Rendering Core Test Support", package: "html-render"),
                .product(name: "PDF Rendering Test Support", package: "pdf-render"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "PDF HTML Rendering Tests",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .target(name: "PDF HTML Rendering"),
                .product(name: "HTML Rendering", package: "html-render"),
                .product(name: "Renderer Document", package: "renderer-document"),
                .target(name: "PDF HTML Rendering Test Support"),
                .product(name: "Binary", package: "binary"),
            ],
            path: "Tests/PDF HTML Rendering Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    let ecosystem: [SwiftSetting] = [
        .strictMemorySafety(),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableExperimentalFeature("Lifetimes"),
        .enableUpcomingFeature("InferIsolatedConformances"),
    ]

    let package: [SwiftSetting] = []

    target.swiftSettings = (target.swiftSettings ?? []) + ecosystem + package
}
