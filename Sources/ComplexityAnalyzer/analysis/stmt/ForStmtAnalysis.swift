
import SwiftSyntax
import SymbolResolver

extension ForStmtSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        var scope = currentScope.newChild(label: "for stmt")
        if let identifier = pattern.as(IdentifierPatternSyntax.self) {
            scope.localVariables.append(.init(
                name: identifier.identifier.text,
                type: .standardLibrary(.any) // TODO: fix
            ))
        }
        body.statements.analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            symbol: symbol,
            currentScope: &scope
        )

        if let list = sequence.sequenceExpr {
            let children = list.elements.children(viewMode: .all)
            var timeComplexity:TimeComplexity? = nil
            if list.elements.count == 3 {
                let expr = list.elements[children.index(after: children.startIndex)]
                if let binaryOpExpr = expr.binaryOperatorExpr {
                    switch binaryOpExpr.operator.text {
                    case "..<":
                        timeComplexity = .init(
                            label: "iterate ClosedRange",
                            lowerBound: .unknown,
                            upperBound: .unknown
                        )
                    case "...":
                        timeComplexity = .init(
                            label: "iterate Range",
                            lowerBound: .unknown,
                            upperBound: .unknown
                        )
                    default:
                        fatalError("unsupported: \(binaryOpExpr.debugDescription)")
                    }
                    if timeComplexity != nil {
                        if let upperBound = list.elements[children.index(before: children.endIndex)].integerLiteralExpr {
                            if let bound = Int(upperBound.literal.text) {
                                timeComplexity!.lowerBound = .integerLiteral(bound)
                                timeComplexity!.upperBound = .integerLiteral(bound)
                            }
                        }
                    }
                }
            }
            if let timeComplexity {
                scope.time.append(timeComplexity)
            }
        } else if let decl = sequence.declReferenceExpr {
            let referencedLocalVariables = currentScope.localVariables.filter({ $0.name == decl.baseName.text })
            if let referencedLocalVariable = referencedLocalVariables.first {
                if referencedLocalVariable.standardType?.isArray ?? false {
                    scope.time.append(.init(
                        label: "iterate \(referencedLocalVariable.type)",
                        lowerBound: .localVariableElementCount(referencedLocalVariable.name),
                        upperBound: .localVariableElementCount(referencedLocalVariable.name)
                    ))
                } else {
                    fatalError("unsupported: \(decl.debugDescription)")
                }
            } else {
                fatalError("unsupported: \(decl.debugDescription)")
            }
        } else {
            fatalError("unsupported: \(sequence.debugDescription)")
        }
        currentScope.time.append(.init(
            label: "for loop: \(sequence.trimmedDescription)",
            lowerBound: .unknown,
            upperBound: .unknown
        ))
        return scope
    }
}