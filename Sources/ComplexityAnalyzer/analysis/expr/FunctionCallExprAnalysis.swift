
import SwiftSyntax
import SymbolResolver

extension FunctionCallExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        var scope = currentScope.newChild(label: "func call")
        if let c = calledExpression.analyzeExprComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            symbol: symbol,
            currentScope: &scope
        ) {
            scope.children.append(c)
        }
        currentScope.children.append(scope)
        currentScope.time.append(.init(
            label: "func call: \(trimmedDescription)",
            lowerBound: .unknown,
            upperBound: .unknown
        ))
        return scope
    }
}