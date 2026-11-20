
import SwiftSyntax
import SwiftSyntaxMacros
import SymbolResolver
import Testing

@Suite
struct SymbolResolverTests {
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