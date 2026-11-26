
import SwiftSyntax
import SymbolResolver

extension NilLiteralExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        let timeComplexity = TimeComplexity(
            label: "nil literal",
            lowerBound: .integerLiteral(1),
            upperBound: .integerLiteral(1)
        )
        currentScope.time.append(timeComplexity)
        return .init(
            label: timeComplexity.label,
            time: [timeComplexity]
        )
    }
}