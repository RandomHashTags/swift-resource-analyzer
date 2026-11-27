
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
        if let base {
            if let baseFuncCall = base.functionCallExpr {
                if let c = baseFuncCall.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, symbol: symbol, currentScope: &scope) {
                    scope.children.append(c)
                }
            } else if let baseDeclRef = base.declReferenceExpr {
                if let c = baseDeclRef.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, symbol: symbol, currentScope: &scope) {
                    scope.children.append(c)
                }
            } else {
                fatalError("unsupported: \(debugDescription)")
            }
        } else {
            fatalError("unsupported: \(debugDescription)")
        }
        currentScope.time.append(.init(
            label: "member access: \(trimmedDescription)",
            lowerBound: .unknown,
            upperBound: .unknown
        ))
        return scope
    }
}