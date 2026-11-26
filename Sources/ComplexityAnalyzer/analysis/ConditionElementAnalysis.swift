
import SwiftSyntax
import SymbolResolver

extension ConditionElementSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        switch condition {
        case .expression(let expr):
            expr.analyzeExprComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                frame: &frame,
                selfType: selfType
            )
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}