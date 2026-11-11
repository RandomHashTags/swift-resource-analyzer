
import SwiftSyntax

extension VariableDeclSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        for binding in bindings {
            if let initalizer = binding.initializer {
                var newFrame = CodeBlockFrame(
                    name: "variable declaration: \(trimmedDescription)",
                    scope: frame.scope
                )
                initalizer.value.analyzeExprComplexity(analyzer: &analyzer, frame: &newFrame)
                frame.dependentFrames.append(.local(newFrame))
            } else {
                let localVariableName:String
                if let variableIdentifier = binding.pattern.as(IdentifierPatternSyntax.self) {
                    localVariableName = variableIdentifier.identifier.text
                } else {
                    fatalError("unsupported: \(debugDescription)")
                }
                var localVariableType = "Any"
                if let typeAnnotation = binding.typeAnnotation {
                    if let typeIdentifier = typeAnnotation.type.as(IdentifierTypeSyntax.self) {
                        localVariableType = typeIdentifier.name.text
                        if let genericArgs = typeIdentifier.genericArgumentClause {
                            localVariableType = localVariableType + "<\(genericArgs.arguments.compactMap({ $0.argument.as(IdentifierTypeSyntax.self)?.name.text }).joined(separator: ", "))>"
                        }
                    } else {
                        fatalError("unsupported: \(debugDescription)")
                    }
                }
                frame.localVariables.append(.init(
                    name: localVariableName,
                    type: localVariableType
                ))
            }
        }
    }
}