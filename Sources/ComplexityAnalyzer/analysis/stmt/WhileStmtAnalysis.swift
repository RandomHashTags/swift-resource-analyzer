
import SwiftSyntax
import SymbolResolver

extension WhileStmtSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        var conditionFrame = frame.subFrame(
            visibility: frame.visibility,
            label: "while loop: \(conditions.trimmedDescription)"
        )
        for condition in conditions {
            condition.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                frame: &conditionFrame,
                selfType: selfType
            )
        }

        var loopFrame = conditionFrame.subFrame(
            visibility: frame.visibility,
            label: "while loop body"
        )
        body.statements.analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            frame: &loopFrame,
            selfType: selfType
        )

        conditionFrame.subFrames.append(.local(loopFrame))
        frame.subFrames.append(.local(conditionFrame))
    }
}