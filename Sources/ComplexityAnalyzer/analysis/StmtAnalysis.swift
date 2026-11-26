
import SwiftSyntax

extension StmtSyntaxProtocol {
    func analyzeStmtComplexity(
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame
    ) {
        switch kind {
        case .deferStmt:  self.as(DeferStmtSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .forStmt:    self.as(ForStmtSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .returnStmt: self.as(ReturnStmtSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .whileStmt:  self.as(WhileStmtSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        default:          fatalError("unsupported: \(debugDescription)")
        }
    }
}