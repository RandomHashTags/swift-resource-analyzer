
import SwiftSyntax
import SymbolResolver

extension TupleExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        for element in elements {
            if let c = element.expression.analyzeExprComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            ) {
                currentScope.children.append(c)
            }
        }
        return nil
    }
}