
import SymbolResolver

protocol SyntaxComplexityAnalyzerProtocol: Sendable, ~Copyable {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    )
}