
import AnalyzerUtilities
import SwiftSyntax
import SymbolResolver

extension FunctionDeclSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        var scope = currentScope.newChild(label: "function \(name.text)")
        scope.localVariables.append(contentsOf: signature.parameterClause.parameters.toLocalVariables(
            selfType: symbol.name,
            generics: symbol.genericParameters
        ))
        body?.statements.analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            symbol: symbol,
            currentScope: &scope
        )
        return scope
    }
}