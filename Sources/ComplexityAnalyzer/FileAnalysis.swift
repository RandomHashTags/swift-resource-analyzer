
import SwiftSyntax
import SymbolResolver

struct FileAnalysis: Sendable {
    let file:SourceFileSyntax
    let fileName:String
}

extension FileAnalysis {
    package func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        module: String
    ) -> [ComplexityScope] {
        let symbol = ComplexSymbol(
            typeScope: .init(module: module),
            name: "",
            genericParameters: [],
            parameters: [],
            syntax: Syntax(file)
        )
        var globalScope = ComplexityScope(label: fileName)
        file.statements.analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            symbol: symbol,
            currentScope: &globalScope
        )
        return globalScope.children
    }
}