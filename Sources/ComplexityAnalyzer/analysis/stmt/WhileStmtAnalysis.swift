
import SwiftSyntax
import SymbolResolver

extension WhileStmtSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        var scope = currentScope.newChild(label: "while stmt")
        for condition in conditions {
            if let c = condition.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &scope
            ) {
                scope.children.append(c)
            }
        }

        var bodyScope = scope.newChild(label: "while body")
        body.statements.analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            symbol: symbol,
            currentScope: &bodyScope
        )

        scope.children.append(bodyScope)

        currentScope.time.append(.init(
            label: "while loop: \(conditions.trimmedDescription)",
            lowerBound: .unknown,
            upperBound: .unknown
        ))
        return scope
    }
}