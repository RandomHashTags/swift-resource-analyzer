
import SwiftSyntax

extension DeferStmtSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        analyzer: inout ComplexityAnalyzer,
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