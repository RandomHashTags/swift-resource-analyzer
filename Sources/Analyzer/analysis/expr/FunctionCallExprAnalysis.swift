
import FoundationEssentials
import SwiftSyntax

extension FunctionCallExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = CodeBlockFrame(
            name: "\(calledExpression)",
            scope: frame.scope
        )
        calledExpression.analyzeExprComplexity(analyzer: &analyzer, frame: &newFrame)
        frame.dependentFrames.append(.external(
            id: calledExpression.id,
            name: newFrame.name
        ))
    }
}