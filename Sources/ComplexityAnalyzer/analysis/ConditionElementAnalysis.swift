
import SwiftSyntax
import SymbolResolver

extension ConditionElementSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        switch condition {
        case .expression(let expr):
            return expr.analyzeExprComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}