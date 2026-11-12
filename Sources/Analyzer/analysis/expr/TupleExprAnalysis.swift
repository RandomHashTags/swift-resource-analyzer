
import SwiftSyntax

extension TupleExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = frame.subFrame(name: "tuple expr: \(trimmedDescription)")
        newFrame.scope = .frameID(frame.uuid)
        for element in elements {
            element.expression.analyzeExprComplexity(analyzer: &analyzer, frame: &newFrame)
        }
        frame.dependentFrames.append(.local(newFrame))
    }
}