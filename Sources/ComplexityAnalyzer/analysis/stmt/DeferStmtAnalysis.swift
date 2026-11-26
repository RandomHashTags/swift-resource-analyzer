
import SwiftSyntax
import SymbolResolver

extension DeferStmtSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        var scope = currentScope.newChild(label: "defer stmt")
        body.statements.analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            symbol: symbol,
            currentScope: &scope
        )
        currentScope.time.append(.init(
            label: "defer stmt",
            lowerBound: .unknown,
            upperBound: .unknown
        ))
        return scope
    }
}