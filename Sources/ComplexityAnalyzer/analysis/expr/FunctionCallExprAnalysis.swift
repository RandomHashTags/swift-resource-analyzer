
import SwiftSyntax
import SymbolResolver

extension FunctionCallExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        var scope = currentScope.newChild(label: "func call: \(trimmedDescription)")
        if let c = calledExpression.analyzeExprComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            symbol: symbol,
            currentScope: &scope
        ) {
            scope.children.append(c)
        }
        currentScope.children.append(scope)

        var symbolId = symbol.typeScope.id()
        symbolId += (symbolId.last == ":" ? "" : ".") + trimmedDescription
        currentScope.time.append(.init(
            label: scope.label,
            lowerBound: .external(symbolId),
            upperBound: .external(symbolId)
        ))
        return scope
    }
}