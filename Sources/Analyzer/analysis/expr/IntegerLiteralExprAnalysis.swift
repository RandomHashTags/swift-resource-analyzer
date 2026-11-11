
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
                lowerBound: .literal(1),
                upperBound: .literal(1)
            )
        ))
    }
}