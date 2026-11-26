
import SwiftSyntax

extension TupleExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = frame.subFrame(
            visibility: frame.visibility,
            label: "tuple expr: \(trimmedDescription)"
        )
        newFrame.scope = .frameID(frame.uuid)
        for element in elements {
            element.expression.analyzeExprComplexity(analyzer: &analyzer, frame: &newFrame)
        }
        frame.siblingFrames.append(.local(newFrame))
    }
}