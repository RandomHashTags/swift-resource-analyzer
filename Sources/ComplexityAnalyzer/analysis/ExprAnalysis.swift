
import SwiftSyntax

extension ExprSyntaxProtocol {
    func analyzeExprComplexity(
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame
    ) {
        switch kind {
        case .assignmentExpr:     self.assignmentExpr!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .booleanLiteralExpr: self.booleanLiteralExpr!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .declReferenceExpr:  break
        case .integerLiteralExpr: self.integerLiteralExpr!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .binaryOperatorExpr: self.binaryOperatorExpr!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .memberAccessExpr:   self.memberAccessExpr!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .nilLiteralExpr:     self.nilLiteralExpr!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .sequenceExpr:       self.sequenceExpr!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .functionCallExpr:   self.functionCallExpr!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        case .tupleExpr:          self.tupleExpr!.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        default:                  fatalError("unsupported: \(debugDescription)")
        }
    }
}