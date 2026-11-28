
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
        let newSymbol = parseSymbol(
            typeScope: .init(module: symbol.typeScope.module),
            generics: symbol.genericParameters
        )
        scope.localVariables.append(contentsOf: signature.parameterClause.parameters.toLocalVariables(
            selfType: newSymbol.name,
            generics: newSymbol.genericParameters
        ))
        body?.statements.analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            symbol: newSymbol,
            currentScope: &scope
        )
        return scope
    }
}