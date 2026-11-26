
import SwiftSyntax
import SymbolResolver

extension DeclSyntaxProtocol {
    func analyzeDeclComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        switch kind {
        case .variableDecl:
            return self.as(VariableDeclSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, symbol: symbol, currentScope: &currentScope)
        case .functionDecl:
            return self.as(FunctionDeclSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, symbol: symbol, currentScope: &currentScope)
        case .structDecl:
            return self.as(StructDeclSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, symbol: symbol, currentScope: &currentScope)
        case .extensionDecl:
            return self.as(ExtensionDeclSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, symbol: symbol, currentScope: &currentScope)
        case .initializerDecl:
            return self.as(InitializerDeclSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, symbol: symbol, currentScope: &currentScope)
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}