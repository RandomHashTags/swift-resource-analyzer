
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
            let newSymbol = self.as(VariableDeclSyntax.self)!.parseSymbol(typeScope: symbol.typeScope, generics: symbol.genericParameters)
            return self.as(VariableDeclSyntax.self)!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: newSymbol,
                currentScope: &currentScope
            )
        case .functionDecl:
            let newSymbol = self.as(FunctionDeclSyntax.self)!.parseSymbol(typeScope: symbol.typeScope, generics: symbol.genericParameters)
            return self.as(FunctionDeclSyntax.self)!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: newSymbol,
                currentScope: &currentScope
            )
        case .structDecl:
            return self.as(StructDeclSyntax.self)!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .extensionDecl:
            return self.as(ExtensionDeclSyntax.self)!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .initializerDecl:
            let newSymbol = self.as(InitializerDeclSyntax.self)!.parseSymbol(typeScope: symbol.typeScope, generics: symbol.genericParameters)
            return self.as(InitializerDeclSyntax.self)!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: newSymbol,
                currentScope: &currentScope
            )
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}