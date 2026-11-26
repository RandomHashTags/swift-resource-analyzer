
import SwiftSyntax

extension DeclSyntaxProtocol {
    func analyzeDeclComplexity(
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame
    ) {
        switch kind {
        case .variableDecl:    self.as(VariableDeclSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .functionDecl:    self.as(FunctionDeclSyntax.self)!._analyzeComplexity(analyzer: &analyzer, frame: &frame, selfType: "// TODO: fixme")
        case .structDecl:      self.as(StructDeclSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .extensionDecl:   self.as(ExtensionDeclSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .initializerDecl: self.as(InitializerDeclSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame, selfType: "// TODO: fixme")
        default:               fatalError("unsupported: \(debugDescription)")
        }
    }
}