
import SwiftSyntax

struct SymbolCache: Sendable {
    var _symbols:[String:AnalyzedSymbol]

    mutating func register(
        hash: String,
        symbol: AnalyzedSymbol
    ) {
        assert(_symbols[hash] == nil)
        _symbols[hash] = symbol
    }
}