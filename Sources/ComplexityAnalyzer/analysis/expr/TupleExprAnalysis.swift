
import SwiftSyntax
import SymbolResolver

extension TupleExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        var newFrame = frame.subFrame(
            visibility: frame.visibility,
            label: "tuple expr: \(trimmedDescription)"
        )
        newFrame.scope = .frameID(frame.uuid)
        for element in elements {
            element.expression.analyzeExprComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                frame: &newFrame,
                selfType: selfType
            )
        }
        frame.siblingFrames.append(.local(newFrame))
    }
}