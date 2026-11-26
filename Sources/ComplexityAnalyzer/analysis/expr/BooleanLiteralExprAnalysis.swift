
import SwiftSyntax

extension BooleanLiteralExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame
    ) {
        frame.complexities.append(.init(
            time: .init(
                label: "bool literal: \(trimmedDescription)",
                lowerBound: .integerLiteral(1),
                upperBound: .integerLiteral(1)
            )
        ))
    }
}