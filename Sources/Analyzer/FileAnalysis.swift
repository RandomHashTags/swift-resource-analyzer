
import SwiftSyntax

struct FileAnalysis: Sendable {
    let file:SourceFileSyntax
    let fileName:String
}

extension FileAnalysis {
    package func analyzeComplexity(
        analyzer: inout Analyzer
    ) {
        var frame = CodeBlockFrame(id: file.id, name: fileName)
        file.statements.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        analyzer.frames[frame.uuid] = frame
    }
}