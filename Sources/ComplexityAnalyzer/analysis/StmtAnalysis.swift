
import SwiftSyntax
import SymbolResolver

extension StmtSyntaxProtocol {
    func analyzeStmtComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        let selfType = "// TODO: fixme?"
        switch kind {
        case .deferStmt:
            self.as(DeferStmtSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .forStmt:
            self.as(ForStmtSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .returnStmt:
            self.as(ReturnStmtSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        case .whileStmt:
            self.as(WhileStmtSyntax.self)!.analyzeComplexity(symbolResolver: &symbolResolver, analyzer: &analyzer, frame: &frame, selfType: selfType)
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}