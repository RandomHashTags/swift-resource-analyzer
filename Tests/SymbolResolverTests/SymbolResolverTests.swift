
import SwiftSyntax
import SwiftSyntaxMacros
import SymbolResolver
import Testing

@Suite
struct SymbolResolverTests {
    let module = "SymbolResolverTests"
}

// MARK: function with generics
extension SymbolResolverTests {
    @Test
    func resolveFunctionWithGenerics() throws {
        let sourceFile = SourceFileSyntax("""
        func hooplaFunctionWithGenerics<T, U: ~Copyable & Sendable>(
            one: some StringProtocol,
            two: T,
            three: borrowing U
        ) {
        }
        """)
        var test = SymbolResolver()
        try test.resolve(module: module, sourceFile: sourceFile)
        try #require(test.symbols.count == 1)

        let symbol = test.symbols.first!
        #expect(symbol.key == "\(module)::hooplaFunctionWithGenerics(one:,two:,three:)")

        try #require(symbol.value.parameters.count == 3)
        #expect(symbol.value.parameters[0].type == .opaque(.stringProtocol))
        #expect(symbol.value.parameters[1].type == .genericParameter(.init(name: "T", conformances: [], equals: [])))
        #expect(symbol.value.parameters[2].type == .borrowing(.genericParameter(.init(name: "U", conformances: [.composition([.suppressed(.copyable), .sendable])], equals: []))))
    }
}

extension SymbolResolverTests {
    @Test
    func bruh() throws {
        let sourceFile = SourceFileSyntax("""
        func globalFunction() {}
        let globalVariable = 0

        struct Hoopla: ~Copyable {
            let _array1:UniqueArray<Int>
            let _array2:[5 of Bool]
            let _array3:[UInt8]

            init(one: String, two: String) {}
            init(three: Int, four: [Int], five six: Bool) {}
            init?(random: Bool) {}

            static func hooplaStaticFunction() -> String {
                ""
            }

            func hooplaFunction() -> Bool {
                return true
            }

            func hooplaFunction() -> Int {
                return 1
            }

            func hooplaFunctionWithGenerics<T, U: ~Copyable>(
                one: some StringProtocol,
                two: T,
                three: borrowing U
            ) {
            }

            lazy var hooplaLazyComputedProperty: Bool = {
                return Bool.random()
            }()
        }

        class Critter {
            static func critterStaticFunction() {}

            init() {}

            func critterFunction() {}
        }

        extension Hoopla {
            struct Doopla {
                init() {}
                func hooplaDooplaFunction() {}
            }

            func hooplaExtensionFunction(_ rly: Bool) {}
        }
        """)
        var test = SymbolResolver()
        try test.resolve(module: "AnalyzerTests", sourceFile: sourceFile)
        for (symbolId, symbol) in test.symbols {
            print("\(symbolId)=\(symbol)")
        }
    }
}