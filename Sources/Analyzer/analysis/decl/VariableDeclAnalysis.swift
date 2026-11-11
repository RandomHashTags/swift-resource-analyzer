
import SwiftSyntax

extension VariableDeclSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        for binding in bindings {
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

            if let initalizer = binding.initializer {
                if localVariableType == "Any" {
                    if let intLiteral = initalizer.value.as(IntegerLiteralExprSyntax.self) {
                        if let _ = Int(intLiteral.literal.text) {
                            localVariableType = "Int"
                        } else if let _ = UInt(intLiteral.literal.text) {
                            localVariableType = "UInt"
                        } else {
                            localVariableType = "some FixedWidthInteger"
                        }
                    } else if let _ = initalizer.value.as(FloatLiteralExprSyntax.self) {
                        localVariableType = "Float"
                    }
                }
                frame.localVariables.append(.init(
                    name: localVariableName,
                    type: localVariableType
                ))

                initalizer.value.analyzeExprComplexity(analyzer: &analyzer, frame: &frame)
            } else {
                frame.localVariables.append(.init(
                    name: localVariableName,
                    type: localVariableType
                ))
            }
        }
    }
}