
import SwiftSyntax
import SymbolResolver

extension StructDeclSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        var scope = currentScope.newChild(label: "struct declared")
        for member in self.memberBlock.members {
            if let c = member.decl.analyzeDeclComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &scope
            ) {
                scope.children.append(c)
            }
        }
        return scope
    }
}