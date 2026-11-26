
import SwiftSyntax
import SymbolResolver

extension ReturnStmtSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        if let expression {
            expression.analyzeExprComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                frame: &frame,
                selfType: selfType
            )
        }
    }
}