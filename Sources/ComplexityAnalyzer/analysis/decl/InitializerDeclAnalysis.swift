
import AnalyzerUtilities
import SwiftSyntax
import SymbolResolver

extension InitializerDeclSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        var scope = currentScope.newChild(label: "initializer declared")
        scope.localVariables.append(contentsOf: signature.parameterClause.parameters.toLocalVariables(
            selfType: symbol.name,
            generics: symbol.genericParameters
        ))
        if let body {
            body.statements.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &scope
            )
        }
        return scope
    }
}