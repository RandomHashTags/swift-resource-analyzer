
import SwiftSyntax
import SymbolResolver

extension AssignmentExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        let timeComplexity = TimeComplexity.init(
            label: "assignment expr: \(trimmedDescription)",
            lowerBound: .integerLiteral(1),
            upperBound: .integerLiteral(1)
        )
        return .init(
            label: timeComplexity.label,
            time: [timeComplexity]
        )
    }
}