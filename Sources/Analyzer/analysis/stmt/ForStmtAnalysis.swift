
import SwiftSyntax

extension ForStmtSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = CodeBlockFrame(id: body.id, name: "forLoop body")
        body.statements.analyzeComplexity(analyzer: &analyzer, frame: &newFrame)
        analyzer.frames[newFrame.uuid] = newFrame
        analyzer.frames[frame.uuid] = frame
    }
}