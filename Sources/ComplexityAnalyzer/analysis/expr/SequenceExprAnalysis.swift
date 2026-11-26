
import AnalyzerUtilities
import SwiftSyntax
import SymbolResolver

private func localVariableTypeIsSupported(type: LiteralType) -> Bool {
    switch type {
    case .standardLibrary(.array),
            .standardLibrary(.contiguousArray),
            .standardLibrary(.uniqueArray):
        return true
    default:
        return false
    }
}

extension SequenceExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        if let index = elements.firstIndex(where: { $0.kind == .assignmentExpr }) {
            analyzeAssignmentComplexity(frame: &currentScope, index: index)
        } else if let index = elements.firstIndex(where: { $0.kind == .unresolvedTernaryExpr }) {
            analyzeUnresolvedTernaryComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope,
                startIndex: elements.startIndex,
                ternaryIndex: index
            )
        } else {
            for element in elements {
                if let c = element.analyzeExprComplexity(
                    symbolResolver: &symbolResolver,
                    analyzer: &analyzer,
                    symbol: symbol,
                    currentScope: &currentScope
                ) {
                    currentScope.children.append(c)
                }
            }
        }
        return nil
    }
}

// MARK: assignment
extension SequenceExprSyntax {
    private func analyzeAssignmentComplexity(
        frame: inout ComplexityScope,
        index: SyntaxChildrenIndex
    ) {
        let variableItems = elements[elements.startIndex..<index]
        let assignmentItems = elements[elements.index(after: index)...]
        if variableItems.count == 1, assignmentItems.count == 1 {
            if let decl = variableItems.first?.declReferenceExpr {
                let localVariables = frame.localVariables.filter({ $0.name == decl.baseName.text })
                if let localVariable = localVariables.first {
                    if localVariableTypeIsSupported(type: localVariable.type) {
                        if let funcCall = assignmentItems.first?.functionCallExpr {
                            if funcCall.calledExpression.memberAccessExpr?.declName.baseName.text == "init" {
                                if funcCall.arguments.count == 2,
                                    funcCall.arguments[funcCall.arguments.startIndex].label?.text == "repeating",
                                    funcCall.arguments[funcCall.arguments.index(before: funcCall.arguments.endIndex)].label?.text == "count"
                                {
                                    let elementArg = funcCall.arguments[funcCall.arguments.startIndex]
                                    let countArg = funcCall.arguments[funcCall.arguments.index(before: funcCall.arguments.endIndex)]
                                    var lowerBound = ComplexityBound.unknown
                                    var upperBound = ComplexityBound.unknown
                                    if let intLiteral = countArg.expression.integerLiteralExpr {
                                        if let int = Int(intLiteral.literal.text) {
                                            lowerBound = .integerLiteral(int)
                                            upperBound = .integerLiteral(int)
                                        }
                                    } else if let countDecl = countArg.expression.declReferenceExpr {
                                        lowerBound = .localVariable(countDecl.baseName.text)
                                        upperBound = .localVariable(countDecl.baseName.text)
                                    }
                                    frame.time.append(.init(
                                        label: "\(decl.baseName.text) assignment: \(elements.trimmedDescription)",
                                        lowerBound: lowerBound,
                                        upperBound: upperBound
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
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope,
        startIndex: SyntaxChildrenIndex, 
        ternaryIndex: SyntaxChildrenIndex
    ) {
        let conditionItems = elements[startIndex..<ternaryIndex]
        for conditionItem in conditionItems {
            if let c = conditionItem.analyzeExprComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                symbol: symbol,
                currentScope: &currentScope
            ) {
                currentScope.children.append(c)
            }
        }

        let ternary = elements[ternaryIndex].unresolvedTernaryExpr!
        if let c = ternary.thenExpression.analyzeExprComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            symbol: symbol,
            currentScope: &currentScope
        ) {
            currentScope.children.append(c)
        }

        let unresolvedTernaryIndexes = elements[elements.index(after: ternaryIndex)...].compactMap({
            $0.is(UnresolvedTernaryExprSyntax.self) ? elements.index(of: $0) : nil
        })

        if unresolvedTernaryIndexes.isEmpty {
            let elseItems = elements[elements.index(after: ternaryIndex)...]
            for elseItem in elseItems {
                if let c = elseItem.analyzeExprComplexity(
                    symbolResolver: &symbolResolver,
                    analyzer: &analyzer,
                    symbol: symbol,
                    currentScope: &currentScope
                ) {
                    currentScope.children.append(c)
                }
            }
        } else {
            for (i, otherTernaryIndex) in unresolvedTernaryIndexes.enumerated() {
                let otherStartIndex = elements.index(before: otherTernaryIndex)
                let endIndex = i == unresolvedTernaryIndexes.count-1 ? elements.endIndex : unresolvedTernaryIndexes[i+1]
                var newScope = currentScope.newChild(
                    label: "ternary: \(elements[otherStartIndex..<endIndex].map({ $0.trimmedDescription }).joined(separator: " "))"
                )
                analyzeUnresolvedTernaryComplexity(
                    symbolResolver: &symbolResolver,
                    analyzer: &analyzer,
                    symbol: symbol,
                    currentScope: &newScope,
                    startIndex: elements.index(before: otherTernaryIndex),
                    ternaryIndex: otherTernaryIndex
                )
                currentScope.children.append(newScope)
                currentScope.time.append(contentsOf: newScope.time)
            }
        }
    }
}