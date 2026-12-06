
import SwiftSyntax
import SymbolResolver

extension StmtSyntaxProtocol {
    func analyzeStmtComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        switch kind {
        case .deferStmt:
            return self.as(DeferStmtSyntax.self)!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .forStmt:
            return self.as(ForStmtSyntax.self)!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .returnStmt:
            return self.as(ReturnStmtSyntax.self)!.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            )
        case .whileStmt:
            return self.as(WhileStmtSyntax.self)!.analyzeComplexity(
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