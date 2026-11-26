
import AnalyzerUtilities
import SwiftSyntax
import SymbolResolver

extension VariableDeclSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        for binding in bindings {
            let localVariableName:String
            if let variableIdentifier = binding.pattern.as(IdentifierPatternSyntax.self) {
                localVariableName = variableIdentifier.identifier.text
            } else {
                fatalError("unsupported: \(debugDescription)")
            }
            var localVariableType = LiteralType.any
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
                if localVariableType == .any {
                    if let intLiteral = initalizer.value.integerLiteralExpr {
                        if let _ = Int(intLiteral.literal.text) {
                            localVariableType = .int
                        } else if let _ = UInt(intLiteral.literal.text) {
                            localVariableType = .uint
                        } else {
                            localVariableType = .opaque(.fixedWidthInteger)
                        }
                    } else if let _ = initalizer.value.as(FloatLiteralExprSyntax.self) {
                        localVariableType = .float
                    }
                }
                frame.localVariables.append(.init(
                    name: localVariableName,
                    type: localVariableType
                ))

                initalizer.value.analyzeExprComplexity(
                    symbolResolver: &symbolResolver,
                    analyzer: &analyzer,
                    frame: &frame,
                    selfType: selfType
                )
            } else {
                frame.localVariables.append(.init(
                    name: localVariableName,
                    type: localVariableType
                ))
            }
        }
    }
}