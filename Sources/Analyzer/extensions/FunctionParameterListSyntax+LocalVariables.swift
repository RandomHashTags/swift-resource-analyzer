
import SwiftSyntax

extension FunctionParameterListSyntax {
    func toLocalVariables() -> [LocalVariable] {
        var array = [LocalVariable]()
        array.reserveCapacity(count)
        for parameter in self {
            if let name = parameter.secondName {
                if let identifier = parameter.type.as(IdentifierTypeSyntax.self) {
                    array.append(.init(
                        name: name.text,
                        type: identifier.name.text
                    ))
                } else {
                    fatalError("unsupported: \(parameter.debugDescription)")
                }
            } else if let identifier = parameter.type.as(IdentifierTypeSyntax.self) {
                array.append(.init(
                    name: parameter.firstName.text,
                    type: identifier.name.text
                ))
            } else {
                fatalError("unsupported: \(parameter.debugDescription)")
            }
        }
        return array
    }
}