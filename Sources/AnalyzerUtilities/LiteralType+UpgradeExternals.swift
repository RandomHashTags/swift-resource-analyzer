
extension LiteralType {
    mutating func upgradeExternals(
        selfType: String?,
        generics: Set<LiteralGenericParameter>
    ) {
        switch self {
        case .external(let s):
            if let generic = generics.first(where: { $0.name == s }) {
                self = .genericParameter(generic)
            } else if s == "Self" {
                guard let selfType else {
                    fatalError("unsupported: \(self)")
                }
                self = .external(selfType)
            }
        
        case .labeled(let label, var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .labeled(label: label, literal)

        case .parameterPack(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .parameterPack(literal)
        case .variadicParameters(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .variadicParameters(literal)
        case .tuple(var array):
            for i in array.indices {
                array[i].upgradeExternals(selfType: selfType, generics: generics)
            }
            self = .tuple(array)
        case .function(var parameters, let isAsync, var throwsType, var returns):
            for i in parameters.indices {
                parameters[i].upgradeExternals(selfType: selfType, generics: generics)
            }
            throwsType?.upgradeExternals(selfType: selfType, generics: generics)
            returns.upgradeExternals(selfType: selfType, generics: generics)
            self = .function(parameters: parameters, isAsync: isAsync, throwsType: throwsType, returns: returns)

        case .borrowing(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .borrowing(literal)
        case .consuming(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .consuming(literal)
        case .inout(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .inout(literal)
        case .sending(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .sending(literal)
        case .composition(var array):
            for i in array.indices {
                array[i].upgradeExternals(selfType: selfType, generics: generics)
            }
            self = .composition(array)

        case .standardLibrary(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .standardLibrary(literal)
        
        case .existential,
                .opaque,
                .suppressed,
                .binaryOperation,
                .genericParameter:
            break
        }
    }
}