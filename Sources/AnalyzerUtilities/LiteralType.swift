
package enum LiteralType: Sendable, Hashable {
    indirect case existential(Self)
    indirect case opaque(Self)
    indirect case parameterPack(Self)
    indirect case variadicParameters(Self)
    indirect case tuple([Self])
    indirect case function(
        parameters: [Self],
        isAsync: Bool,
        throwsType: Self?,
        returns: Self
    )

    indirect case suppressed(Self)
    indirect case borrowing(Self)
    indirect case consuming(Self)
    indirect case `inout`(Self)
    indirect case sending(Self)
    indirect case composition([Self])

    case binaryOperation(String)
    indirect case labeled(label: String, Self)

    case standardLibrary(StandardLibraryLiteralType)

    case genericParameter(LiteralGenericParameter)
    case external(String)
}

// MARK: namespace
extension LiteralType {
    package var namespace: String? {
        switch self {
        case .standardLibrary(let type):
            return type.namespace
        case .genericParameter(let p):
            return p.name
        case .external(let s):
            return s
        default:
            return nil
        }
    }
}

// MARK: variable type
extension LiteralType {
    package func variableType(variableName: String) -> LiteralType? {
        switch self {
        case .tuple(let array), .composition(let array):
            for type in array {
                if let v = type.variableType(variableName: variableName) {
                    return v
                }
            }
        case .labeled(let label, let type):
            return variableName == label ? type : nil
        default:
            break
        }
        return nil
    }
}