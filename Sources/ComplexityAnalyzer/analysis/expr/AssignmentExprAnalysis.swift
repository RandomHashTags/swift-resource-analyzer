
import SwiftSyntax

extension AssignmentExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        frame.complexities.append(.init(
            time: .init(
                label: "assignment expr: \(trimmedDescription)",
                lowerBound: .integerLiteral(1),
                upperBound: .integerLiteral(1)
            )
        ))
    }
}