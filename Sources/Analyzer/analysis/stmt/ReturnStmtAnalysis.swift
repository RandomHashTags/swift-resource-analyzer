
import SwiftSyntax

extension ReturnStmtSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        if let expression {
            expression.analyzeExprComplexity(analyzer: &analyzer, frame: &frame)
        }
    }
}