
import SwiftSyntax

package func parseLiteralGenericParameters(
    generics: Set<LiteralGenericParameter> = [],
    parameterClause: GenericParameterClauseSyntax?,
    whereClause: GenericWhereClauseSyntax?
) -> Set<LiteralGenericParameter> {
    var parameters = [String:LiteralGenericParameter]()
    if let parameterClause {
        for parameter in parameterClause.parameters {
            var conformances = [LiteralType]()
            if let inheritedType = parameter.inheritedType {
                conformances.append(inheritedType.literalType(generics: generics))
            }
            if parameters[parameter.name.text] != nil {
                fatalError("generic parameter already defined: \(parameterClause.debugDescription)")
            }
            parameters[parameter.name.text] = .init(
                name: parameter.name.text,
                conformances: conformances,
                equals: []
            )
        }
    }
    if let whereClause {
        for requirement in whereClause.requirements {
            switch requirement.requirement {
            case .conformanceRequirement(let conformance):
                let parameterName = conformance.leftType.as(IdentifierTypeSyntax.self)!.name.text
                guard parameters[parameterName] != nil else {
                    fatalError("generic parameter \(parameterName) not found for conformance")
                }
                let conformanceLiteral = conformance.rightType.literalType(generics: generics)
                parameters[parameterName]!.conformances.append(conformanceLiteral)
            default:
                fatalError("unsupported: \(requirement.debugDescription)")
            }
        }
    }
    return Set<LiteralGenericParameter>(parameters.values)
}