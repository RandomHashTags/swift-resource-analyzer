
import FoundationEssentials
import SwiftSyntax

extension SequenceExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        for element in elements {
            if element.kind == .functionCallExpr {
                let functionCallExpr = element.as(FunctionCallExprSyntax.self)!
                let childFrameName = "\(functionCallExpr.calledExpression)"
                frame.dependentFrames.append(.init(
                    id: functionCallExpr.id,
                    name: childFrameName
                ))
            }
        }
        var complexity = Complexity()
        complexity.time.isKnown = true
        frame.complexities.append(complexity)
    }
}