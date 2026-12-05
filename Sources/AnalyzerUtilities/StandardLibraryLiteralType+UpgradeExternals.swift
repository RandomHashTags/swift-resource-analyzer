
extension StandardLibraryLiteralType {
    mutating func upgradeExternals(
        selfType: String?,
        generics: Set<LiteralGenericParameter>
    ) {
        switch self {
        case .collection(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .collection(literal)
        case .rangeExpression(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .rangeExpression(literal)

        case .collectionDifference(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .collectionDifference(literal)
        case .collectionOfOne(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .collectionOfOne(literal)
        case .joinedSequence(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .joinedSequence(literal)
        case .keyedDecodingContainer(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .keyedDecodingContainer(literal)
        case .keyedEncodingContainer(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .keyedEncodingContainer(literal)
        case .lazyCollection(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .lazyCollection(literal)
        case .lazyDropWhileCollection(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .lazyDropWhileCollection(literal)
        case .lazyDropWhileSequence(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .lazyDropWhileSequence(literal)
        case .lazyFilterCollection(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .lazyFilterCollection(literal)
        case .lazyFilterSequence(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .lazyFilterSequence(literal)
        case .lazyPrefixWhileCollection(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .lazyPrefixWhileCollection(literal)
        case .lazyPrefixWhileSequence(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .lazyPrefixWhileSequence(literal)
        case .lazySequence(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .lazySequence(literal)
        case .partialKeyPath(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .partialKeyPath(literal)

        case .optional(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .optional(literal)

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
        case .simdMask(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .simdMask(literal)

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

        case .range(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .range(literal)
        case .closedRange(var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .closedRange(literal)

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
        case .keyPath(var rootType, var valueType):
            rootType.upgradeExternals(selfType: selfType, generics: generics)
            valueType.upgradeExternals(selfType: selfType, generics: generics)
            self = .keyPath(rootType: rootType, valueType: valueType)
        case .keyValuePairs(var keyType, var valueType):
            keyType.upgradeExternals(selfType: selfType, generics: generics)
            valueType.upgradeExternals(selfType: selfType, generics: generics)
            self = .keyValuePairs(keyType: keyType, valueType: valueType)
        case .referenceWritableKeyPath(var rootType, var valueType):
            rootType.upgradeExternals(selfType: selfType, generics: generics)
            valueType.upgradeExternals(selfType: selfType, generics: generics)
            self = .referenceWritableKeyPath(rootType: rootType, valueType: valueType)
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
        case .writableKeyPath(var rootType, var valueType):
            rootType.upgradeExternals(selfType: selfType, generics: generics)
            valueType.upgradeExternals(selfType: selfType, generics: generics)
            self = .writableKeyPath(rootType: rootType, valueType: valueType)
        default:
            break
        }
    }
}