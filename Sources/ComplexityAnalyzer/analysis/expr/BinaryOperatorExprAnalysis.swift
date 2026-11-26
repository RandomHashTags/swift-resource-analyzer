
import SwiftSyntax
import SymbolResolver

extension BinaryOperatorExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        switch self.operator.text {
        case "+",
                "+=",
                "&+",
                "&+=",

                "*",
                "*=",
                "&*",
                "&*=",

                "/",
                "/=",

                "&",
                "|",
                "^",
                "^=",

                "<<",
                "<<=",
                ">>",
                ">>=",

                "-",
                "-=",
                "&-",
                "&-=",

                "||",
                "&&",

                "&=",
                "|=",

                "<",
                "<=",
                ">",
                ">=",
                "==",
                "!=",
                
                "..<",
                "...":
            frame.complexities.append(.init(
                time: .init(
                    label: "binary op: \(trimmedDescription)",
                    lowerBound: .integerLiteral(1),
                    upperBound: .integerLiteral(1)
                )
            ))
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}