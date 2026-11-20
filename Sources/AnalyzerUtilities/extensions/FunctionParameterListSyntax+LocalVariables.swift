
import SwiftSyntax

extension FunctionParameterListSyntax {
    package func toLocalVariables() -> [LocalVariable] {
        var array = [LocalVariable]()
        array.reserveCapacity(count)
        for parameter in self {
            if let name = parameter.secondName {
                if let identifier = parameter.type.as(IdentifierTypeSyntax.self) {
                    array.append(.init(
                        name: name.text,
                        type: identifier.name.text.literalType
                    ))
                } else {
                    fatalError("unsupported: \(parameter.debugDescription)")
                }
            } else if let identifier = parameter.type.as(IdentifierTypeSyntax.self) {
                array.append(.init(
                    name: parameter.firstName.text,
                    type: identifier.name.text.literalType
                ))
            } else if let arrayType = parameter.type.as(ArrayTypeSyntax.self) {
                array.append(.init(
                    name: parameter.firstName.text,
                    type: arrayType.trimmedDescription.literalType
                ))
            } else {
                fatalError("unsupported: \(parameter.debugDescription)")
            }
        }
        return array
    }
}