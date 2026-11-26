
import SwiftSyntax
import SymbolResolver

extension AssignmentExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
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