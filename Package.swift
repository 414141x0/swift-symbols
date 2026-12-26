// swift-tools-version: 6.2

import PackageDescription

let settings: [SwiftSetting] = [.swiftLanguageMode(.v6), .strictMemorySafety(), .enableUpcomingFeature("InternalImportsByDefault")]

let package = Package(
    name: "swift-symbols",
    products: [.library(name: "VectorSymbols", targets: ["VectorSymbols"])],
    targets: [
        .target(name: "VectorSymbols", swiftSettings: settings),
        .testTarget(name: "VectorSymbolsTests", dependencies: ["VectorSymbols"], swiftSettings: settings),
    ]
)
