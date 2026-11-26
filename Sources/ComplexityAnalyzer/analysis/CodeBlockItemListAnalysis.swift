
import SwiftSyntax
import SymbolResolver

extension CodeBlockItemListSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        for statement in self {
            switch statement.item {
            case .decl(let decl):
                decl.analyzeDeclComplexity(
                    symbolResolver: &symbolResolver,
                    analyzer: &analyzer,
                    frame: &frame,
                    selfType: selfType
                )
            case .expr(let expr):
                expr.analyzeExprComplexity(
                    symbolResolver: &symbolResolver,
                    analyzer: &analyzer,
                    frame: &frame,
                    selfType: selfType
                )
            case .stmt(let stmt):
                stmt.analyzeStmtComplexity(
                    symbolResolver: &symbolResolver,
                    analyzer: &analyzer,
                    frame: &frame,
                    selfType: selfType
                )
            }
        }
    }
}