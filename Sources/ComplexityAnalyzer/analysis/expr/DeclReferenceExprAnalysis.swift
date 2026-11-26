
import SwiftSyntax
import SymbolResolver

extension DeclReferenceExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        let timeComplexity = TimeComplexity(
            label: "decl reference: \(baseName.text)",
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