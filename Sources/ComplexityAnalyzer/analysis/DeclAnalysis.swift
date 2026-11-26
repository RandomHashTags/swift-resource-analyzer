
import SwiftSyntax
import SymbolResolver

extension DeclSyntaxProtocol {
    func analyzeDeclComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        let selfType = "// TODO: fixme?"
        switch kind {
        case .variableDecl:
            self.as(VariableDeclSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .functionDecl:
            self.as(FunctionDeclSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .structDecl:
            self.as(StructDeclSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .extensionDecl:
            self.as(ExtensionDeclSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .initializerDecl:
            self.as(InitializerDeclSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}