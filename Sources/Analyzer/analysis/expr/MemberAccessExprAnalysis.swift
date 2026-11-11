
import SwiftSyntax

extension MemberAccessExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = frame.subFrame(name: "member access expr: \(trimmedDescription)")
        if let base {
            if let baseFuncCall = base.as(FunctionCallExprSyntax.self) {
                if let declRef = baseFuncCall.calledExpression.as(DeclReferenceExprSyntax.self) {
                    let isStatic = baseFuncCall.leftParen == nil && baseFuncCall.rightParen == nil
                    newFrame.scope = .item(
                        type: declRef.baseName.text,
                        item: declName.baseName.text,
                        isStatic: isStatic
                    )
                } else {
                    fatalError("unsupported: \(debugDescription)")
                }
            } else {
                fatalError("unsupported: \(debugDescription)")
            }
        } else {
            fatalError("unsupported: \(debugDescription)")
        }
        frame.dependentFrames.append(.local(newFrame))
    }
}