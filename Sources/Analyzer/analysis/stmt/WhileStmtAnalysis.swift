
import SwiftSyntax

extension WhileStmtSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var conditionFrame = frame.subFrame(name: "while loop: \(conditions.trimmedDescription)")
        for condition in conditions {
            condition.analyzeComplexity(analyzer: &analyzer, frame: &conditionFrame)
        }

        var loopFrame = conditionFrame.subFrame(name: "while loop body")
        body.statements.analyzeComplexity(analyzer: &analyzer, frame: &loopFrame)

        conditionFrame.dependentFrames.append(.local(loopFrame))
        frame.dependentFrames.append(.local(conditionFrame))
    }
}