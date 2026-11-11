
import SwiftSyntax

extension InitializerDeclSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = CodeBlockFrame(
            name: "initializer: \(trimmedDescription)",
            scope: frame.scope
        )
        newFrame.localVariables.append(contentsOf: frame.localVariables)
        for parameter in signature.parameterClause.parameters {
            if let name = parameter.secondName {
                if let identifier = parameter.type.as(IdentifierTypeSyntax.self) {
                    newFrame.localVariables.append(.init(
                        name: name.text,
                        type: identifier.name.text
                    ))
                } else {
                    fatalError("unsupported: \(parameter.debugDescription)")
                }
            } else if let identifier = parameter.type.as(IdentifierTypeSyntax.self) {
                newFrame.localVariables.append(.init(
                    name: parameter.firstName.text,
                    type: identifier.name.text
                ))
            } else {
                fatalError("unsupported: \(parameter.debugDescription)")
            }
        }
        if let body {
            body.statements.analyzeComplexity(analyzer: &analyzer, frame: &newFrame)
        }
        frame.dependentFrames.append(.local(newFrame))
    }
}