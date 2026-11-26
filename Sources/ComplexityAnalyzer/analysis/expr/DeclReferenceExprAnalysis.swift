
/*
import SwiftSyntax
import SymbolResolver

extension DeclReferenceExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        let isStatic = baseFuncCall.leftParen == nil && baseFuncCall.rightParen == nil
            frame.scope = .item(
                type: declRef.baseName.text,
                item: declName.baseName.text,
                isStatic: isStatic
            )
    }
}*/