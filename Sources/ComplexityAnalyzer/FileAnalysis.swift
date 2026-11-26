
import SwiftSyntax

struct FileAnalysis: Sendable {
    let file:SourceFileSyntax
    let fileName:String
}

extension FileAnalysis {
    package func analyzeComplexity(
        analyzer: inout ComplexityAnalyzer
    ) {
        var frame = CodeBlockFrame(
            visibility: .internal,
            label: fileName,
            scope: .global
        )
        file.statements.analyzeComplexity(analyzer: &analyzer, frame: &frame)
    }
}