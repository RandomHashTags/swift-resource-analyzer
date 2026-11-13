
import SwiftSyntax

extension BinaryOperatorExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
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