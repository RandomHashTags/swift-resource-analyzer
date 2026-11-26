
import SwiftSyntax

extension ConditionElementSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame
    ) {
        switch condition {
        case .expression(let expr):
            expr.analyzeExprComplexity(analyzer: &analyzer, frame: &frame)
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}