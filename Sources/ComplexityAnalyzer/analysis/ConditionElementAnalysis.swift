
import SwiftSyntax

extension ConditionElementSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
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