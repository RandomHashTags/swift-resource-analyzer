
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

        case .optional(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .optional(literal)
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

        case .ref(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .ref(literal)
        case .mutableRef(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .mutableRef(literal)

        case .simd2(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .simd2(literal)
        case .simd4(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .simd4(literal)
        case .simd8(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .simd8(literal)
        case .simd16(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .simd16(literal)
        case .simd32(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .simd32(literal)
        case .simd64(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .simd64(literal)

        case .array(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .array(literal)
        case .arraySlice(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .arraySlice(literal)
        case .contiguousArray(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .contiguousArray(literal)
        case .inlineArray(let size, var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .inlineArray(size: size, literal)
        case .uniqueArray(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .uniqueArray(literal)

        case .span(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .span(literal)
        case .mutableSpan(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .mutableSpan(literal)
        case .outputSpan(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .outputSpan(literal)
        case .rawSpan(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .rawSpan(literal)

        case .set(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .set(literal)

        case .dictionary(var key, var value):
            key.upgradeExternals(selfType: selfType, generics: generics)
            value.upgradeExternals(selfType: selfType, generics: generics)
            self = .dictionary(key: key, value: value)

        case .checkedContinuation(var successType, var errorType):
            successType.upgradeExternals(selfType: selfType, generics: generics)
            errorType.upgradeExternals(selfType: selfType, generics: generics)
            self = .checkedContinuation(successType: successType, errorType: errorType)
        case .continuation(var successType, var errorType):
            successType.upgradeExternals(selfType: selfType, generics: generics)
            errorType.upgradeExternals(selfType: selfType, generics: generics)
            self = .continuation(successType: successType, errorType: errorType)
        case .result(var successType, var errorType):
            successType.upgradeExternals(selfType: selfType, generics: generics)
            errorType.upgradeExternals(selfType: selfType, generics: generics)
            self = .result(successType: successType, errorType: errorType)
        case .task(var successType, var failureType):
            successType.upgradeExternals(selfType: selfType, generics: generics)
            failureType.upgradeExternals(selfType: selfType, generics: generics)
            self = .task(successType: successType, failureType: failureType)
        case .taskGroup(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .taskGroup(literal)
        case .throwingTaskGroup(var childTaskResult, var failureError):
            childTaskResult.upgradeExternals(selfType: selfType, generics: generics)
            failureError.upgradeExternals(selfType: selfType, generics: generics)
            self = .throwingTaskGroup(childTaskResult: childTaskResult, failureError: failureError)
        case .throwingDiscardingTaskGroup(var failureError):
            failureError.upgradeExternals(selfType: selfType, generics: generics)
            self = .throwingDiscardingTaskGroup(failureError)

        default:
            break
        }
    }
}