
import SwiftSyntax
import SymbolResolver

extension FunctionCallExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        var newFrame = frame.subFrame(
            visibility: frame.visibility,
            label: "\(calledExpression)"
        )
        calledExpression.analyzeExprComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            frame: &newFrame,
            selfType: selfType
        )
        frame.siblingFrames.append(.external(
            symbol: "\(trimmedDescription)",
            label: newFrame.label
        ))
    }
}