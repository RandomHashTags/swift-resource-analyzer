
import SymbolResolver

protocol SyntaxComplexityAnalyzerProtocol: Sendable, ~Copyable {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope?
}