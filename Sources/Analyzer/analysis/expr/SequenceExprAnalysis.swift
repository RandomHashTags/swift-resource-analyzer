
import FoundationEssentials
import SwiftSyntax

extension SequenceExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = CodeBlockFrame(
            name: "sequence expr elements: \(trimmedDescription)",
            scope: frame.scope
        )
        for element in elements {
            element.analyzeExprComplexity(analyzer: &analyzer, frame: &newFrame)
        }
        frame.dependentFrames.append(.local(newFrame))
    }
}