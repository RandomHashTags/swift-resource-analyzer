
import SwiftSyntax

extension AssignmentExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        frame.complexities.append(.init(
            time: .init(
                label: "assignment expr: \(trimmedDescription)",
                lowerBound: .literal(1),
                upperBound: .literal(1)
            )
        ))
    }
}