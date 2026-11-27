
public enum LiteralType: Sendable, Hashable {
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

    case standardLibrary(StandardLibraryLiteralType)

    // foundation essentials
    case foundationEssentialsDate
    case foundationEssentialsUUID

    case genericParameter(LiteralGenericParameter)
    case external(String)
}

// MARK: namespace
extension LiteralType {
    package var namespace: String? {
        switch self {
        case .standardLibrary(let type):
            return type.namespace
        case .external(let s):
            return s
        default:
            return nil
        }
    }
}