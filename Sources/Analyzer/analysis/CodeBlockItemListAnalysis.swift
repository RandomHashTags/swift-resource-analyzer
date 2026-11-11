
import SwiftSyntax

extension CodeBlockItemListSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        for statement in self {
            switch statement.item {
            case .decl(let decl):
                decl.analyzeDeclComplexity(analyzer: &analyzer, frame: &frame)
            case .expr(let expr):
                expr.analyzeExprComplexity(analyzer: &analyzer, frame: &frame)
            case .stmt(let stmt):
                stmt.analyzeStmtComplexity(analyzer: &analyzer, frame: &frame)
            }
        }
    }
}