
import SwiftSyntax

extension ExprSyntaxProtocol {
    func analyzeExprComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        switch kind {
        case .assignmentExpr:     self.as(AssignmentExprSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .booleanLiteralExpr: self.as(BooleanLiteralExprSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .declReferenceExpr:  break
        case .integerLiteralExpr: self.as(IntegerLiteralExprSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .binaryOperatorExpr: self.as(BinaryOperatorExprSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .memberAccessExpr:   self.as(MemberAccessExprSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .nilLiteralExpr:     self.as(NilLiteralExprSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .sequenceExpr:       self.as(SequenceExprSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .functionCallExpr:   self.as(FunctionCallExprSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .tupleExpr:          self.as(TupleExprSyntax.self)!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        default:                  fatalError("unsupported: \(debugDescription)")
        }
    }
}