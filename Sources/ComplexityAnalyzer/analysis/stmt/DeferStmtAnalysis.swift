
import SwiftSyntax

extension DeferStmtSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = frame.subFrame(
            visibility: frame.visibility,
            label: "defer stmt: \(trimmedDescription)"
        )
        body.statements.analyzeComplexity(analyzer: &analyzer, frame: &newFrame)
        frame.siblingFrames.append(.local(newFrame))
    }
}