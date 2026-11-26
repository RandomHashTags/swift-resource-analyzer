
import SwiftSyntax
import SymbolResolver

extension CodeBlockItemListSyntax {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) {
        for statement in self {
            switch statement.item {
            case .decl(let decl):
                if let c = decl.analyzeDeclComplexity(
                    symbolResolver: &symbolResolver,
                    analyzer: &analyzer,
                    symbol: symbol,
                    currentScope: &currentScope
                ) {
                    currentScope.children.append(c)
                }
            case .expr(let expr):
                if let c = expr.analyzeExprComplexity(
                    symbolResolver: &symbolResolver,
                    analyzer: &analyzer,
                    symbol: symbol,
                    currentScope: &currentScope
                ) {
                    currentScope.children.append(c)
                }
            case .stmt(let stmt):
                if let c = stmt.analyzeStmtComplexity(
                    symbolResolver: &symbolResolver,
                    analyzer: &analyzer,
                    symbol: symbol,
                    currentScope: &currentScope
                ) {
                    currentScope.children.append(c)
                }
            }
        }
    }
}