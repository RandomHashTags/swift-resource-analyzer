
import SwiftSyntax
import SymbolResolver

extension MemberAccessExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        var newFrame = frame.subFrame(
            visibility: frame.visibility,
            label: "member access expr: \(trimmedDescription)"
        )
        if let base {
            if let baseFuncCall = base.functionCallExpr {
                analyzeBaseFuncCallComplexity(frame: &newFrame, funcCall: baseFuncCall)
            } else if let baseDeclRef = base.declReferenceExpr {
                analyzeBaseDeclReferenceComplexity(frame: &newFrame, decl: baseDeclRef)
            } else {
                fatalError("unsupported: \(debugDescription)")
            }
        } else {
            fatalError("unsupported: \(debugDescription)")
        }
        frame.siblingFrames.append(.local(newFrame))
    }
}

// MARK: base func call
extension MemberAccessExprSyntax {
    private func analyzeBaseFuncCallComplexity(
        frame: inout CodeBlockFrame,
        funcCall: FunctionCallExprSyntax
    ) {
        if let declRef = funcCall.calledExpression.declReferenceExpr {
            let isStatic = funcCall.leftParen == nil && funcCall.rightParen == nil
            frame.scope = .item(
                type: declRef.baseName.text,
                item: declName.baseName.text,
                isStatic: isStatic
            )
        } else {
            fatalError("unsupported: \(debugDescription)")
        }
    }
}

// MARK: base decl ref
extension MemberAccessExprSyntax {
    private func analyzeBaseDeclReferenceComplexity(
        frame: inout CodeBlockFrame,
        decl: DeclReferenceExprSyntax
    ) {
        switch decl.baseName.text {
        case "Bool":
            switch declName.baseName.text {
            case "random":
                frame.complexities.append(.init(time: .init(
                    label: "Bool.random",
                    lowerBound: .integerLiteral(1),
                    upperBound: .integerLiteral(1)
                )))
            default:
                fatalError("unsupported: \(debugDescription)")
            }
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}