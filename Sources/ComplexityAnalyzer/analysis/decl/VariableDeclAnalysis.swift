
import AnalyzerUtilities
import SwiftSyntax
import SymbolResolver

extension VariableDeclSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        var scope = currentScope.newChild(label: "variables declared")
        var declaredVariables = [LocalVariable]()
        for binding in bindings {
            let localVariableName:String
            if let variableIdentifier = binding.pattern.as(IdentifierPatternSyntax.self) {
                localVariableName = variableIdentifier.identifier.text
            } else {
                fatalError("unsupported: \(debugDescription)")
            }
            var localVariableType = LiteralType.standardLibrary(.any)
            if let typeAnnotation = binding.typeAnnotation {
                if let typeIdentifier = typeAnnotation.type.as(IdentifierTypeSyntax.self) {
                    var targetType = typeIdentifier.name.text
                    if let genericArgs = typeIdentifier.genericArgumentClause {
                        targetType += "<\(genericArgs.arguments.compactMap({ $0.argument.as(IdentifierTypeSyntax.self)?.name.text }).joined(separator: ", "))>"
                    }
                    localVariableType = targetType.literalType
                } else {
                    fatalError("unsupported: \(debugDescription)")
                }
            }

            if let initalizer = binding.initializer {
                if localVariableType == .standardLibrary(.any) {
                    if let intLiteral = initalizer.value.integerLiteralExpr {
                        if let _ = Int(intLiteral.literal.text) {
                            localVariableType = .standardLibrary(.int)
                        } else if let _ = UInt(intLiteral.literal.text) {
                            localVariableType = .standardLibrary(.uint)
                        } else {
                            localVariableType = .opaque(.standardLibrary(.fixedWidthInteger))
                        }
                    } else if let _ = initalizer.value.as(FloatLiteralExprSyntax.self) {
                        localVariableType = .standardLibrary(.float)
                    }
                }
                let declaredVariable = LocalVariable(
                    name: localVariableName,
                    type: localVariableType
                )
                scope.localVariables.append(declaredVariable)
                declaredVariables.append(declaredVariable)

                if let c = initalizer.value.analyzeExprComplexity(
                    symbolResolver: &symbolResolver,
                    analyzer: &analyzer,
                    symbol: symbol,
                    currentScope: &scope
                ) {
                    scope.children.append(c)
                }
            } else {
                let declaredVariable = LocalVariable(
                    name: localVariableName,
                    type: localVariableType
                )
                scope.localVariables.append(declaredVariable)
                declaredVariables.append(declaredVariable)
            }
        }
        currentScope.time.append(.init(
            label: "variable declarations: \(declaredVariables.map({ $0.name }).joined(separator: ", "))",
            lowerBound: .unknown,
            upperBound: .unknown
        ))
        currentScope.localVariables.append(contentsOf: declaredVariables)
        return scope
    }
}