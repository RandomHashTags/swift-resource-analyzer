// DO NOT MANUALLY EDIT!
//
// GENERATED 2026-12-09 00:56:47 +0000

extension StandardLibraryLiteralType {
    mutating func upgradeExternals(
        selfType: String?,
        generics: Set<LiteralGenericParameter>
    ) {
        switch self {
        case .anyBidirectionalCollection(var one),
            .anyRandomAccessCollection(var one),
            .array(var one),
            .arraySlice(var one),
            .asyncDropFirstSequence(var one),
            .asyncDropWhileSequence(var one),
            .asyncFilterSequence(var one),
            .asyncPrefixSequence(var one),
            .asyncPrefixWhileSequence(var one),
            .asyncStream(var one),
            .asyncThrowingDropWhileSequence(var one),
            .asyncThrowingFilterSequence(var one),
            .asyncThrowingPrefixWhileSequence(var one),
            .bidirectionalCollection(var one),
            .borrowingIteratorAdapter(var one),
            .clock(var one),
            .closedRange(var one),
            .collection(var one),
            .collectionDifference(var one),
            .collectionOfOne(var one),
            .contiguousArray(var one),
            .countableClosedRange(var one),
            .countablePartialRangeFrom(var one),
            .countableRange(var one),
            .defaultIndices(var one),
            .discontiguousSlice(var one),
            .dropFirstSequence(var one),
            .dropWhileSequence(var one),
            .emptyCollection(var one),
            .enumeratedIterator(var one),
            .enumeratedSequence(var one),
            .flattenCollection(var one),
            .flattenSequence(var one),
            .identifiable(var one),
            .indexingIterator(var one),
            .instantProtocol(var one),
            .iteratorProtocol(var one),
            .iteratorSequence(var one),
            .joinedSequence(var one),
            .keyedDecodingContainer(var one),
            .keyedEncodingContainer(var one),
            .lazyCollection(var one),
            .lazyDropWhileCollection(var one),
            .lazyDropWhileSequence(var one),
            .lazyFilterCollection(var one),
            .lazyFilterSequence(var one),
            .lazyPrefixWhileCollection(var one),
            .lazyPrefixWhileSequence(var one),
            .lazySequence(var one),
            .memoryLayout(var one),
            .mutableCollection(var one),
            .mutableRef(var one),
            .mutableSpan(var one),
            .optional(var one),
            .outputSpan(var one),
            .partialKeyPath(var one),
            .partialRangeFrom(var one),
            .partialRangeThrough(var one),
            .partialRangeUpTo(var one),
            .prefixSequence(var one),
            .randomAccessCollection(var one),
            .randomNumberGenerator(var one),
            .range(var one),
            .rangeExpression(var one),
            .rangeReplaceableCollection(var one),
            .rangeSet(var one),
            .rawRepresentable(var one),
            .ref(var one),
            .regex(var one),
            .regexComponent(var one),
            .repeated(var one),
            .reversedCollection(var one),
            .simd16(var one),
            .simd2(var one),
            .simd32(var one),
            .simd4(var one),
            .simd64(var one),
            .simd8(var one),
            .simdMask(var one),
            .sequence(var one),
            .set(var one),
            .setAlgebra(var one),
            .setIndex(var one),
            .setIterator(var one),
            .slice(var one),
            .span(var one),
            .strideThrough(var one),
            .strideThroughIterator(var one),
            .strideTo(var one),
            .strideToIterator(var one),
            .strideable(var one),
            .taskGroup(var one),
            .taskLocal(var one),
            .throwingDiscardingTaskGroup(var one),
            .unfoldFirstSequence(var one),
            .uniqueArray(var one),
            .uniqueBox(var one),
            .unmanaged(var one),
            .unsafeBufferPointer(var one),
            .unsafeMutableBufferPointer(var one),
            .unsafeMutablePointer(var one),
            .unsafePointer(var one),
            .unsafeThrowingContinuation(var one)
            :
            one.upgradeExternals(selfType: selfType, generics: generics)
            let key = namespace.split(separator: "<")[0]
            guard let oneNamespace = one.namespace,
                case .standardLibrary(let upgraded) = Self.parseWithGenerics(input: "\(key)<\(oneNamespace)>", generics: generics)
            else {
                fatalError("unsupported: \(self)")
            }
            self = upgraded
        
        case .asyncCompactMapSequence(var one, var two),
            .asyncFlatMapSequence(var one, var two),
            .asyncIteratorProtocol(var one, var two),
            .asyncMapSequence(var one, var two),
            .asyncSequence(var one, var two),
            .asyncThrowingCompactMapSequence(var one, var two),
            .asyncThrowingFlatMapSequence(var one, var two),
            .asyncThrowingMapSequence(var one, var two),
            .asyncThrowingStream(var one, var two),
            .borrowingIteratorProtocol(var one, var two),
            .checkedContinuation(var one, var two),
            .continuation(var one, var two),
            .dictionary(var one, var two),
            .dictionaryIndex(var one, var two),
            .dictionaryIterator(var one, var two),
            .dictionaryLiteral(var one, var two),
            .keyPath(var one, var two),
            .keyValuePairs(var one, var two),
            .lazyMapCollection(var one, var two),
            .lazyMapSequence(var one, var two),
            .managedBuffer(var one, var two),
            .managedBufferPointer(var one, var two),
            .referenceWritableKeyPath(var one, var two),
            .result(var one, var two),
            .task(var one, var two),
            .throwingTaskGroup(var one, var two),
            .unfoldSequence(var one, var two),
            .unsafeContinuation(var one, var two),
            .writableKeyPath(var one, var two),
            .zip2Sequence(var one, var two)
            :
            one.upgradeExternals(selfType: selfType, generics: generics)
            two.upgradeExternals(selfType: selfType, generics: generics)
            let key = namespace.split(separator: "<")[0]
            guard let oneNamespace = one.namespace,
                let twoNamespace = two.namespace,
                case .standardLibrary(let upgraded) = Self.parseWithGenerics(input: "\(key)<\(oneNamespace), \(twoNamespace)>", generics: generics)
            else {
                fatalError("unsupported: \(self)")
            }
            self = upgraded

        case .inlineArray(let count, var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .inlineArray(count: count, element: literal)
        default:
            break
        }
    }
}