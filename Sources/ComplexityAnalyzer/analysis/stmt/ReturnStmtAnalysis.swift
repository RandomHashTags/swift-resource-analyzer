
import SwiftSyntax
import SymbolResolver

extension ReturnStmtSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        if let expression {
            if let c = expression.analyzeExprComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            ) {
                currentScope.time.append(.init(
                    label: "return stmt: \(trimmedDescription)",
                    lowerBound: .unknown,
                    upperBound: .unknown
                ))
                return c
            }
        }
        return nil
    }
}