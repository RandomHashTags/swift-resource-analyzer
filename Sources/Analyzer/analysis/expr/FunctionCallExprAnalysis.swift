
import FoundationEssentials
import SwiftSyntax

extension FunctionCallExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = frame.subFrame(name: "\(calledExpression)")
        calledExpression.analyzeExprComplexity(analyzer: &analyzer, frame: &newFrame)
        frame.dependentFrames.append(.external(
            id: calledExpression.id,
            name: newFrame.name
        ))
    }
}