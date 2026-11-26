
import SwiftSyntax

extension WhileStmtSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame
    ) {
        var conditionFrame = frame.subFrame(
            visibility: frame.visibility,
            label: "while loop: \(conditions.trimmedDescription)"
        )
        for condition in conditions {
            condition.analyzeComplexity(analyzer: &analyzer, frame: &conditionFrame)
        }

        var loopFrame = conditionFrame.subFrame(
            visibility: frame.visibility,
            label: "while loop body"
        )
        body.statements.analyzeComplexity(analyzer: &analyzer, frame: &loopFrame)

        conditionFrame.subFrames.append(.local(loopFrame))
        frame.subFrames.append(.local(conditionFrame))
    }
}