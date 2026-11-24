// swift-tools-version:6.4

import PackageDescription

let package = Package(
    name: "swift-complexity-analyzer",
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-syntax", from: "604.0.0"),
    ],
    targets: [
        // MARK: Utilities
        .target(
            name: "AnalyzerUtilities",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftParser", package: "swift-syntax")
            ]
        ),

        // MARK: Analyzer
        .target(
            name: "Analyzer",
            dependencies: [
                "AnalyzerUtilities",
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftParser", package: "swift-syntax")
            ]
        ),

        // MARK: Symbol Resolver
        .target(
            name: "SymbolResolver",
            dependencies: [
                "AnalyzerUtilities",
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftParser", package: "swift-syntax")
            ]
        ),


        // MARK: Tests
        .testTarget(
            name: "SymbolResolverTests",
            dependencies: [
                "SymbolResolver",
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftParser", package: "swift-syntax")
            ]
        ),

        .testTarget(
            name: "AnalyzerTests",
            dependencies: [
                "Analyzer",
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftParser", package: "swift-syntax")
            ]
        )
    ]
)
