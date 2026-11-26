
import SwiftSyntax

extension FunctionCallExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = frame.subFrame(
            visibility: frame.visibility,
            label: "\(calledExpression)"
        )
        calledExpression.analyzeExprComplexity(analyzer: &analyzer, frame: &newFrame)
        frame.siblingFrames.append(.external(
            symbol: "\(trimmedDescription)",
            label: newFrame.label
        ))
    }
}