
import SwiftSyntax

extension StmtSyntaxProtocol {
    func analyzeStmtComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        switch kind {
        case .forStmt:    self.as(ForStmtSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .returnStmt: self.as(ReturnStmtSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        default:          fatalError("unsupported: \(debugDescription)")
        }
    }
}