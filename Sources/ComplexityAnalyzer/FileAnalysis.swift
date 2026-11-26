
import SwiftSyntax
import SymbolResolver

struct FileAnalysis: Sendable {
    let file:SourceFileSyntax
    let fileName:String
}

extension FileAnalysis {
    package func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        selfType: String
    ) {
        var frame = CodeBlockFrame(
            visibility: .internal,
            label: fileName,
            scope: .global
        )
        file.statements.analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            frame: &frame,
            selfType: selfType
        )
    }
}