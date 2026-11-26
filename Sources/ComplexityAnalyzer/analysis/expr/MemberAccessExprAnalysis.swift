
import SwiftSyntax
import SymbolResolver

extension MemberAccessExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        var scope = currentScope.newChild(label: "member access")
        if let base {
            if let baseFuncCall = base.functionCallExpr {
                analyzeBaseFuncCallComplexity(frame: &scope, funcCall: baseFuncCall)
            } else if let baseDeclRef = base.declReferenceExpr {
                analyzeBaseDeclReferenceComplexity(frame: &scope, decl: baseDeclRef)
            } else {
                fatalError("unsupported: \(debugDescription)")
            }
        } else {
            fatalError("unsupported: \(debugDescription)")
        }
        currentScope.time.append(.init(
            label: "member access: \(trimmedDescription)",
            lowerBound: .unknown,
            upperBound: .unknown
        ))
        return scope
    }
}

// MARK: base func call
extension MemberAccessExprSyntax {
    private func analyzeBaseFuncCallComplexity(
        frame: inout ComplexityScope,
        funcCall: FunctionCallExprSyntax
    ) {
        if let declRef = funcCall.calledExpression.declReferenceExpr {
            let isStatic = funcCall.leftParen == nil && funcCall.rightParen == nil
        } else {
            fatalError("unsupported: \(debugDescription)")
        }
    }
}

// MARK: base decl ref
extension MemberAccessExprSyntax {
    private func analyzeBaseDeclReferenceComplexity(
        frame: inout ComplexityScope,
        decl: DeclReferenceExprSyntax
    ) {
        switch decl.baseName.text {
        case "Bool":
            switch declName.baseName.text {
            case "random":
                frame.time.append(.init(
                    label: "Bool.random",
                    lowerBound: .integerLiteral(1),
                    upperBound: .integerLiteral(1)
                ))
            default:
                fatalError("unsupported: \(debugDescription)")
            }
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}