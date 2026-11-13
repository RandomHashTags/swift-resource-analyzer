
import SwiftSyntax

extension ForStmtSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = frame.subFrame(
            visibility: frame.visibility,
            label: "for iteration: \(sequence.trimmedDescription)"
        )
        if let identifier = pattern.as(IdentifierPatternSyntax.self) {
            newFrame.localVariables.append(.init(
                name: identifier.identifier.text,
                type: .any // TODO: fix
            ))
        }
        body.statements.analyzeComplexity(analyzer: &analyzer, frame: &newFrame)

        if let list = sequence.as(SequenceExprSyntax.self) {
            let children = list.elements.children(viewMode: .all)
            var timeComplexity:TimeComplexity? = nil
            if list.elements.count == 3 {
                let expr = list.elements[children.index(after: children.startIndex)]
                if let binaryOpExpr = expr.as(BinaryOperatorExprSyntax.self) {
                    switch binaryOpExpr.operator.text {
                    case "..<":
                        timeComplexity = .init(label: "iterate ClosedRange")
                    case "...":
                        timeComplexity = .init(label: "iterate Range")
                    default:
                        fatalError("unsupported: \(binaryOpExpr.debugDescription)")
                    }
                    if timeComplexity != nil {
                        if let upperBound = list.elements[children.index(before: children.endIndex)].as(IntegerLiteralExprSyntax.self) {
                            if let bound = Int(upperBound.literal.text) {
                                timeComplexity!.lowerBound = .integerLiteral(bound)
                                timeComplexity!.upperBound = .integerLiteral(bound)
                            }
                        }
                    }
                }
            }
            if let timeComplexity {
                newFrame.complexities.append(.init(
                    time: timeComplexity
                ))
            }
        } else if let decl = sequence.as(DeclReferenceExprSyntax.self) {
            let referencedLocalVariables = frame.localVariables.filter({ $0.name == decl.baseName.text })
            if let referencedLocalVariable = referencedLocalVariables.first {
                if referencedLocalVariable.type.isArray {
                    newFrame.complexities.append(.init(
                        time: .init(
                            label: "iterate \(referencedLocalVariable.type)",
                            lowerBound: .localVariableElementCount(referencedLocalVariable.name),
                            upperBound: .localVariableElementCount(referencedLocalVariable.name)
                        )
                    ))
                } else {
                    fatalError("unsupported: \(sequence.debugDescription)")
                }
            } else {
                fatalError("unsupported: \(sequence.debugDescription)")
            }
        } else {
            fatalError("unsupported: \(sequence.debugDescription)")
        }
        frame.subFrames.append(.local(newFrame))
    }
}