
extension LiteralType {
    mutating func upgradeExternalsToGenericsIfPossible(generics: Set<LiteralGenericParameter>) {
        switch self {
        case .external(let s):
            if let generic = generics.first(where: { $0.name == s }) {
                self = .genericParameter(generic)
            }
        
        case .optional(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .optional(literal)
        case .parameterPack(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .parameterPack(literal)
        case .variadicParameters(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .variadicParameters(literal)
        case .tuple(var array):
            for i in array.indices {
                array[i].upgradeExternalsToGenericsIfPossible(generics: generics)
            }
            self = .tuple(array)
        case .function(var parameters, let isAsync, var throwsType, var returns):
            for i in parameters.indices {
                parameters[i].upgradeExternalsToGenericsIfPossible(generics: generics)
            }
            throwsType?.upgradeExternalsToGenericsIfPossible(generics: generics)
            returns.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .function(parameters: parameters, isAsync: isAsync, throwsType: throwsType, returns: returns)

        case .borrowing(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .borrowing(literal)
        case .consuming(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .consuming(literal)
        case .inout(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .inout(literal)
        case .sending(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .sending(literal)

        case .ref(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .ref(literal)
        case .mutableRef(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .mutableRef(literal)

        case .simd2(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .simd2(literal)
        case .simd4(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .simd4(literal)
        case .simd8(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .simd8(literal)
        case .simd16(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .simd16(literal)
        case .simd32(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .simd32(literal)
        case .simd64(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .simd64(literal)

        case .array(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .array(literal)
        case .arraySlice(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .arraySlice(literal)
        case .contiguousArray(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .contiguousArray(literal)
        case .inlineArray(let size, var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .inlineArray(size: size, literal)
        case .uniqueArray(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .uniqueArray(literal)

        case .span(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .span(literal)
        case .mutableSpan(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .mutableSpan(literal)
        case .outputSpan(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .outputSpan(literal)
        case .rawSpan(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .rawSpan(literal)

        case .set(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .set(literal)

        case .dictionary(var key, var value):
            key.upgradeExternalsToGenericsIfPossible(generics: generics)
            value.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .dictionary(key: key, value: value)

        case .checkedContinuation(var successType, var errorType):
            successType.upgradeExternalsToGenericsIfPossible(generics: generics)
            errorType.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .checkedContinuation(successType: successType, errorType: errorType)
        case .continuation(var successType, var errorType):
            successType.upgradeExternalsToGenericsIfPossible(generics: generics)
            errorType.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .continuation(successType: successType, errorType: errorType)
        case .result(var successType, var errorType):
            successType.upgradeExternalsToGenericsIfPossible(generics: generics)
            errorType.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .result(successType: successType, errorType: errorType)
        case .task(var successType, var failureType):
            successType.upgradeExternalsToGenericsIfPossible(generics: generics)
            failureType.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .task(successType: successType, failureType: failureType)
        case .taskGroup(var literal):
            literal.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .taskGroup(literal)
        case .throwingTaskGroup(var childTaskResult, var failureError):
            childTaskResult.upgradeExternalsToGenericsIfPossible(generics: generics)
            failureError.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .throwingTaskGroup(childTaskResult: childTaskResult, failureError: failureError)
        case .throwingDiscardingTaskGroup(var failureError):
            failureError.upgradeExternalsToGenericsIfPossible(generics: generics)
            self = .throwingDiscardingTaskGroup(failureError)

        default:
            break
        }
    }
}