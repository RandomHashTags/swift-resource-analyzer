
import SwiftSyntax

extension ExprSyntaxProtocol {
    func analyzeExprComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        switch kind {
        case .declReferenceExpr:  break
        case .integerLiteralExpr: break
        case .binaryOperatorExpr: break
        case .sequenceExpr:       return self.as(SequenceExprSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        default:                  fatalError("unsupported: \(kind)")
        }
    }
}