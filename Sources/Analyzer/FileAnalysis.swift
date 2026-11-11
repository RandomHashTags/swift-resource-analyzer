
import SwiftSyntax

struct FileAnalysis: Sendable {
    let file:SourceFileSyntax
    let fileName:String
}

extension FileAnalysis {
    package func analyzeComplexity(
        analyzer: inout Analyzer
    ) {
        var frame = CodeBlockFrame(
            name: fileName,
            scope: .global
        )
        file.statements.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        analyzer.frames[frame.uuid] = frame
    }
}