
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
                    localVariableType = targetType.literalType(generics: symbol.genericParameters)
                } else {
                    fatalError("unsupported: \(debugDescription)")
                }
            }

            if let initalizer = binding.initializer {
                if localVariableType == .standardLibrary(.any) {
                    if let v = initalizer.value.toLiteralType(generics: symbol.genericParameters) {
                        localVariableType = v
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
                    scope.appendChild(c)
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
        //print("VariableDeclAnalysis;declaredVariables=\(declaredVariables)")
        currentScope.localVariables.append(contentsOf: declaredVariables)
        return scope
    }
}