
import FoundationEssentials
import SwiftSyntax

extension IntegerLiteralExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        frame.complexities.append(.init(
            time: .init(
                label: "integer literal: \(trimmedDescription)",
                lowerBound: .integerLiteral(1),
                upperBound: .integerLiteral(1)
            )
        ))
    }
}