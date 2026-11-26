
import SwiftSyntax
import SymbolResolver

extension BinaryOperatorExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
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
            let timeComplexity = TimeComplexity(
                label: "binary op: \(trimmedDescription)",
                lowerBound: .integerLiteral(1),
                upperBound: .integerLiteral(1)
            )
            currentScope.time.append(timeComplexity)
            return .init(
                label: timeComplexity.label,
                time: [timeComplexity]
            )
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}