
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
        var scope = currentScope.newChild(label: "member access: \(trimmedDescription)")
        let (lowerBound, upperBound) = __computeExprTimeComplexity(
            symbol: symbol,
            localVariables: currentScope.localVariables,
            generics: symbol.genericParameters,
            expr: ExprSyntax(self),
            args: "" // TODO: fix?
        )
        scope.time.append(.init(
            label: scope.label,
            lowerBound: lowerBound,
            upperBound: upperBound
        ))
        //print("MemberAccessExprSyntax;analyzeComplexity;debugDescription=\(debugDescription)")
        return scope
    }
}