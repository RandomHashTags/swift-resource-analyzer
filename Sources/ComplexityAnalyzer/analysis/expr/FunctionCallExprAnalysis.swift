
import FoundationEssentials
import SwiftSyntax

extension FunctionCallExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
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