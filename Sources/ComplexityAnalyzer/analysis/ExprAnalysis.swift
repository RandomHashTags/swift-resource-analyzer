
import SwiftSyntax
import SymbolResolver

extension ExprSyntaxProtocol {
    func analyzeExprComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        switch kind {
        case .assignmentExpr:
            return self.assignmentExpr!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .booleanLiteralExpr:
            return self.booleanLiteralExpr!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .declReferenceExpr:
            return self.as(DeclReferenceExprSyntax.self)!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )

        case .integerLiteralExpr:
            return self.integerLiteralExpr!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .binaryOperatorExpr:
            return self.binaryOperatorExpr!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .memberAccessExpr:
            return self.memberAccessExpr!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .nilLiteralExpr:
            return self.nilLiteralExpr!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .sequenceExpr:
            return self.sequenceExpr!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .functionCallExpr:
            return self.functionCallExpr!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .tupleExpr:
            return self.tupleExpr!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}