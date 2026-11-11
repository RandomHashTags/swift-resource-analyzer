
import SwiftSyntax

extension TupleExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = CodeBlockFrame(
            name: "tuple expr: \(trimmedDescription)",
            scope: .frameID(frame.uuid)
        )
        for element in elements {
            element.expression.analyzeExprComplexity(analyzer: &analyzer, frame: &newFrame)
        }
        frame.dependentFrames.append(.local(newFrame))
    }
}