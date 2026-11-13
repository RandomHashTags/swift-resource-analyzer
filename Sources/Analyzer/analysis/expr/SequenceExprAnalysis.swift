
import FoundationEssentials
import SwiftSyntax

private func localVariableTypeIsSupported(type: LiteralType) -> Bool {
    switch type {
    case .array, .contiguousArray, .uniqueArray:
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
        var newFrame = frame.subFrame(
            visibility: frame.visibility,
            label: "sequence expr elements: \(trimmedDescription)"
        )
        if let index = elements.firstIndex(where: { $0.kind == .assignmentExpr }) {
            analyzeAssignmentComplexity(frame: &newFrame, index: index)
        } else if let index = elements.firstIndex(where: { $0.kind == .unresolvedTernaryExpr }) {
            analyzeUnresolvedTernaryComplexity(
                analyzer: &analyzer,
                frame: &newFrame,
                startIndex: elements.startIndex,
                ternaryIndex: index
            )
        } else {
            for element in elements {
                element.analyzeExprComplexity(analyzer: &analyzer, frame: &newFrame)
            }
        }
        frame.siblingFrames.append(.local(newFrame))
    }
}

// MARK: assignment
extension SequenceExprSyntax {
    private func analyzeAssignmentComplexity(
        frame: inout CodeBlockFrame,
        index: SyntaxChildrenIndex
    ) {
        let variableItems = elements[elements.startIndex..<index]
        let assignmentItems = elements[elements.index(after: index)...]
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
                                            lowerBound = .integerLiteral(int)
                                            upperBound = .integerLiteral(int)
                                        }
                                    } else if let countDecl = countArg.expression.as(DeclReferenceExprSyntax.self) {
                                        lowerBound = .localVariable(countDecl.baseName.text)
                                        upperBound = .localVariable(countDecl.baseName.text)
                                    }
                                    frame.complexities.append(.init(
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
    }
}

// MARK: ternary
extension SequenceExprSyntax {
    private func analyzeUnresolvedTernaryComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame,
        startIndex: SyntaxChildrenIndex, 
        ternaryIndex: SyntaxChildrenIndex
    ) {
        let conditionItems = elements[startIndex..<ternaryIndex]
        for conditionItem in conditionItems {
            conditionItem.analyzeExprComplexity(analyzer: &analyzer, frame: &frame)
        }

        let ternary = elements[ternaryIndex].as(UnresolvedTernaryExprSyntax.self)!
        ternary.thenExpression.analyzeExprComplexity(analyzer: &analyzer, frame: &frame)

        let unresolvedTernaryIndexes = elements[elements.index(after: ternaryIndex)...].compactMap({
            $0.is(UnresolvedTernaryExprSyntax.self) ? elements.index(of: $0) : nil
        })

        if unresolvedTernaryIndexes.isEmpty {
            let elseItems = elements[elements.index(after: ternaryIndex)...]
            for elseItem in elseItems {
                elseItem.analyzeExprComplexity(analyzer: &analyzer, frame: &frame)
            }
        } else {
            for (i, otherTernaryIndex) in unresolvedTernaryIndexes.enumerated() {
                let otherStartIndex = elements.index(before: otherTernaryIndex)
                let endIndex = i == unresolvedTernaryIndexes.count-1 ? elements.endIndex : unresolvedTernaryIndexes[i+1]
                var newFrame = frame.subFrame(
                    visibility: frame.visibility,
                    label: "ternary expr: \(elements[otherStartIndex..<endIndex].map({ $0.trimmedDescription }).joined(separator: " "))"
                )
                analyzeUnresolvedTernaryComplexity(
                    analyzer: &analyzer,
                    frame: &newFrame,
                    startIndex: elements.index(before: otherTernaryIndex),
                    ternaryIndex: otherTernaryIndex
                )
                frame.siblingFrames.append(.local(newFrame))
            }
        }
    }
}