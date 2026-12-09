
import SwiftSyntax

public struct SymbolResolver: Sendable {
    package internal(set) var symbols = [String:ComplexSymbol]()

    public init() {
    }
}

// MARK: index
extension SymbolResolver {
    public mutating func index(
        module: String,
        sourceFile: SourceFileSyntax
    ) throws(ResolveError) {
        let typeScope = ComplexSymbolTypeScope(module: module)
        for stmt in sourceFile.statements {
            var symbols = [ComplexSymbol]()
            switch stmt.item {
            case .decl(let decl):
                symbols = decl.parseSymbols(
                    typeScope: typeScope,
                    generics: []
                )

            default:
                break
            }
            for symbol in symbols {
                try index(module: module, symbol: symbol)
            }
        }
    }
}

extension SymbolResolver {
    private mutating func index(
        module: String,
        symbol: ComplexSymbol
    ) throws(ResolveError) {
        let symbolId = symbol.id()
        guard symbols[symbolId] == nil else { throw .symbolAlreadyExists(symbol: symbolId) }
        symbols[symbolId] = symbol
    }
}

// MARK: lookup
extension SymbolResolver {
    package func lookup(symbol: String) -> ComplexSymbol? {
        return symbols[symbol]
    }
}