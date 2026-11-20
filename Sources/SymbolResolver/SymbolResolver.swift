
import SwiftSyntax

public struct SymbolResolver: Sendable {
    public internal(set) var symbols = [String:ComplexSymbol]()

    public init() {
    }
}

// MARK: resolve
extension SymbolResolver {
    public mutating func resolve(
        module: String,
        sourceFile: SourceFileSyntax
    ) throws(ResolveError) {
        for stmt in sourceFile.statements {
            var symbols = [ComplexSymbol]()
            switch stmt.item {
            case .decl(let decl):
                symbols = decl.parseSymbols(module: module, typeScope: [])
            default:
                break
            }
            for symbol in symbols {
                try record(module: module, symbol: symbol)
            }
        }
    }
}

// MARK: record
extension SymbolResolver {
    private mutating func record(
        module: String,
        symbol: ComplexSymbol
    ) throws(ResolveError) {
        let symbolId = symbol.id()
        guard symbols[symbolId] == nil else { throw .symbolAlreadyExists(symbol: symbolId) }
        symbols[symbolId] = symbol
    }
}