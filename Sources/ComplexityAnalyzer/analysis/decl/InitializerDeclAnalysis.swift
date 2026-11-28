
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
        let newSymbol = parseSymbol(
            typeScope: .init(module: symbol.typeScope.module),
            generics: symbol.genericParameters
        )
        scope.localVariables.append(contentsOf: signature.parameterClause.parameters.toLocalVariables(
            selfType: newSymbol.name,
            generics: newSymbol.genericParameters
        ))
        if let body {
            body.statements.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: newSymbol,
                currentScope: &scope
            )
        }
        return scope
    }
}