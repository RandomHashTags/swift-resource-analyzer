
import SwiftSyntax
import SymbolResolver

extension DeferStmtSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        var newFrame = frame.subFrame(
            visibility: frame.visibility,
            label: "defer stmt: \(trimmedDescription)"
        )
        body.statements.analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            frame: &newFrame,
            selfType: selfType
        )
        frame.siblingFrames.append(.local(newFrame))
    }
}