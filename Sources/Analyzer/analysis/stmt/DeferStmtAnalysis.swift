
import SwiftSyntax

extension DeferStmtSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = frame.subFrame(name: "defer stmt: \(trimmedDescription)")
        body.statements.analyzeComplexity(analyzer: &analyzer, frame: &newFrame)
        frame.dependentFrames.append(.local(newFrame))
    }
}