
import FoundationEssentials
import SwiftSyntax

private func localVariableTypeIsSupported(type: String) -> Bool {
    switch type.split(separator: "<").first {
    case "Array",
            "ContiguousArray",
            "UniqueArray":
        return true
    default:
        return false
    }
}

extension SequenceExprSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = CodeBlockFrame(
            name: "sequence expr elements: \(trimmedDescription)",
            scope: frame.scope
        )
        if let assignmentIndex = elements.firstIndex(where: { $0.kind == .assignmentExpr }) {
            let variableItems = elements[elements.startIndex..<assignmentIndex]
            let assignmentItems = elements[elements.index(after: assignmentIndex)...]
            if variableItems.count == 1, assignmentItems.count == 1 {
                if let decl = variableItems.first?.as(DeclReferenceExprSyntax.self) {
                    let localVariables = frame.localVariables.filter({ $0.name == decl.baseName.text })
                    if let localVariable = localVariables.first {
                        if localVariableTypeIsSupported(type: localVariable.type) {
                            if let funcCall = assignmentItems.first?.as(FunctionCallExprSyntax.self) {
                                if funcCall.calledExpression.as(MemberAccessExprSyntax.self)?.declName.baseName.text == "init" {
                                    if funcCall.arguments.count == 2,
                                        funcCall.arguments[funcCall.arguments.startIndex].label?.text == "repeating",
                                        funcCall.arguments[funcCall.arguments.index(before: funcCall.arguments.endIndex)].label?.text == "count"
                                    {
                                        let elementArg = funcCall.arguments[funcCall.arguments.startIndex]
                                        let countArg = funcCall.arguments[funcCall.arguments.index(before: funcCall.arguments.endIndex)]
                                        var lowerBound = ComplexityBound.unknown
                                        var upperBound = ComplexityBound.unknown
                                        if let intLiteral = countArg.expression.as(IntegerLiteralExprSyntax.self) {
                                            if let int = Int(intLiteral.literal.text) {
                                                lowerBound = .literal(int)
                                                upperBound = .literal(int)
                                            }
                                        } else if let countDecl = countArg.expression.as(DeclReferenceExprSyntax.self) {
                                            lowerBound = .localVariable(countDecl.baseName.text)
                                            upperBound = .localVariable(countDecl.baseName.text)
                                        }
                                        newFrame.complexities.append(.init(
                                            time: .init(
                                                label: "\(decl.baseName.text) assignment: \(elements.trimmedDescription)",
                                                lowerBound: lowerBound,
                                                upperBound: upperBound
                                            )
                                        ))
                                    } else {
                                        fatalError("unsupported: \(funcCall.arguments)")
                                    }
                                } else {
                                    fatalError("unsupported: \(funcCall.debugDescription)")
                                }
                            } else {
                                fatalError("unsupported: \(assignmentItems.first!.debugDescription)")
                            }
                        } else {
                            fatalError("unsupported: \(localVariable)")
                        }
                    } else {
                        fatalError("unsupported: \(debugDescription)")
                    }
                } else {
                    fatalError("unsupported: \(debugDescription)")
                }
            } else {
                fatalError("unsupported: \(debugDescription)")
            }
        } else {
            for element in elements {
                element.analyzeExprComplexity(analyzer: &analyzer, frame: &newFrame)
            }
        }
        frame.dependentFrames.append(.local(newFrame))
    }
}