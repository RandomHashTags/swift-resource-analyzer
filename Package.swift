// swift-tools-version:6.4

import PackageDescription

let package = Package(
    name: "swift-resource-analyzer",
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-syntax", from: "604.0.0"),
    ],
    targets: [
        // MARK: CodeGen
        .executableTarget(
            name: "CodeGen"
        ),

        // MARK: Utilities
        .target(
            name: "AnalyzerUtilities",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftParser", package: "swift-syntax")
            ]
        ),

        // MARK: StdlibProperties
        .target(
            name: "StdlibProperties",
            dependencies: [
                "AnalyzerUtilities"
            ]
        ),

        // MARK: StdlibPropertiesTimeComplexity
        .target(
            name: "StdlibPropertiesTimeComplexity",
            dependencies: [
                "AnalyzerUtilities",
                "StdlibProperties"
            ]
        ),

        // MARK: ComplexityAnalyzer
        .target(
            name: "ComplexityAnalyzer",
            dependencies: [
                "AnalyzerUtilities",
                "StdlibProperties",
                "StdlibPropertiesTimeComplexity",
                "SymbolResolver",
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftParser", package: "swift-syntax")
            ]
        ),

        // MARK: SymbolResolver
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
            name: "ComplexityAnalyzerTests",
            dependencies: [
                "ComplexityAnalyzer",
                "SymbolResolver",
                "StdlibProperties",
                "StdlibPropertiesTimeComplexity",
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftParser", package: "swift-syntax")
            ]
        )
    ]
)
