
import SwiftSyntax

extension ReturnStmtSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame
    ) {
        if let expression {
            expression.analyzeExprComplexity(analyzer: &analyzer, frame: &frame)
        }
    }
}