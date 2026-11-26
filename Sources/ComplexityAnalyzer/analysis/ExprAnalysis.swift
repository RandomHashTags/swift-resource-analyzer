
import SwiftSyntax
import SymbolResolver

extension ExprSyntaxProtocol {
    func analyzeExprComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        let selfType = "// TODO: fixme?"
        switch kind {
        case .assignmentExpr:
            self.assignmentExpr!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .booleanLiteralExpr:
            self.booleanLiteralExpr!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .declReferenceExpr:
            break
        case .integerLiteralExpr:
            self.integerLiteralExpr!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .binaryOperatorExpr:
            self.binaryOperatorExpr!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .memberAccessExpr:
            self.memberAccessExpr!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .nilLiteralExpr:
            self.nilLiteralExpr!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .sequenceExpr:
            self.sequenceExpr!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .functionCallExpr:
            self.functionCallExpr!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .tupleExpr:
            self.tupleExpr!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}