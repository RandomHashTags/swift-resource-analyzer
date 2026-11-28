
import AnalyzerUtilities
import SwiftSyntax
import SymbolResolver

extension MemberAccessExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        var scope = currentScope.newChild(label: "member access")
        let reference = ComplexSymbolReference.parse(symbol: symbol, expr: ExprSyntax(self))
        if let c = base?.analyzeExprComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            symbol: symbol,
            currentScope: &scope
        ) {
            scope.children.append(c)
        }
        currentScope.time.append(.init(
            label: "member access: \(trimmedDescription)",
            lowerBound: .unknown,
            upperBound: .unknown
        ))
        return scope
    }
}