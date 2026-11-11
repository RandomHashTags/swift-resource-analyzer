
import SwiftSyntax

extension DeclSyntaxProtocol {
    func analyzeDeclComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        switch kind {
        case .variableDecl: self.as(VariableDeclSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .functionDecl: self.as(FunctionDeclSyntax.self)!._analyzeComplexity(analyzer: &analyzer, frame: &frame)
        default: fatalError("unsupported: \(kind)")
        }
    }
}