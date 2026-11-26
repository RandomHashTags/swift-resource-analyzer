
protocol SyntaxComplexityAnalyzerProtocol: Sendable, ~Copyable {
    func analyzeComplexity(
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame
    )
}