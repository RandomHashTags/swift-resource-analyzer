// DO NOT MANUALLY EDIT!
//
// GENERATED 2026-12-09 00:57:22 +0000

extension StandardLibraryLiteralType {
    package static func _parseWithGenerics(
        input: some StringProtocol,
        generics: Set<LiteralGenericParameter>
    ) -> StandardLibraryLiteralType? {
        guard let degeneric = input.split(separator: "<").first else { return nil }
        switch degeneric {

        // single generic
        case "AnyBidirectionalCollection",
                "AnyRandomAccessCollection",
                "Array",
                "ArraySlice",
                "AsyncDropFirstSequence",
                "AsyncDropWhileSequence",
                "AsyncFilterSequence",
                "AsyncPrefixSequence",
                "AsyncPrefixWhileSequence",
                "AsyncStream",
                "AsyncThrowingDropWhileSequence",
                "AsyncThrowingFilterSequence",
                "AsyncThrowingPrefixWhileSequence",
                "BidirectionalCollection",
                "BorrowingIteratorAdapter",
                "Clock",
                "ClosedRange",
                "Collection",
                "CollectionDifference",
                "CollectionOfOne",
                "ContiguousArray",
                "CountableClosedRange",
                "CountablePartialRangeFrom",
                "CountableRange",
                "DefaultIndices",
                "DiscontiguousSlice",
                "DropFirstSequence",
                "DropWhileSequence",
                "EmptyCollection",
                "EnumeratedIterator",
                "EnumeratedSequence",
                "FlattenCollection",
                "FlattenSequence",
                "Identifiable",
                "IndexingIterator",
                "InstantProtocol",
                "IteratorProtocol",
                "IteratorSequence",
                "JoinedSequence",
                "KeyedDecodingContainer",
                "KeyedEncodingContainer",
                "LazyCollection",
                "LazyDropWhileCollection",
                "LazyDropWhileSequence",
                "LazyFilterCollection",
                "LazyFilterSequence",
                "LazyPrefixWhileCollection",
                "LazyPrefixWhileSequence",
                "LazySequence",
                "MemoryLayout",
                "MutableCollection",
                "MutableRef",
                "MutableSpan",
                "Optional",
                "OutputSpan",
                "PartialKeyPath",
                "PartialRangeFrom",
                "PartialRangeThrough",
                "PartialRangeUpTo",
                "PrefixSequence",
                "RandomAccessCollection",
                "RandomNumberGenerator",
                "Range",
                "RangeExpression",
                "RangeReplaceableCollection",
                "RangeSet",
                "RawRepresentable",
                "Ref",
                "Regex",
                "RegexComponent",
                "Repeated",
                "ReversedCollection",
                "SIMD16",
                "SIMD2",
                "SIMD32",
                "SIMD4",
                "SIMD64",
                "SIMD8",
                "SIMDMask",
                "Sequence",
                "Set",
                "SetAlgebra",
                "SetIndex",
                "SetIterator",
                "Slice",
                "Span",
                "StrideThrough",
                "StrideThroughIterator",
                "StrideTo",
                "StrideToIterator",
                "Strideable",
                "TaskGroup",
                "TaskLocal",
                "ThrowingDiscardingTaskGroup",
                "UnfoldFirstSequence",
                "UniqueArray",
                "UniqueBox",
                "Unmanaged",
                "UnsafeBufferPointer",
                "UnsafeMutableBufferPointer",
                "UnsafeMutablePointer",
                "UnsafePointer",
                "UnsafeThrowingContinuation"
                :
            let nestedType = parseLiteralType(
                input: input[input.index(after: input.firstIndex(of: "<")!)..<input.index(before: input.endIndex)],
                generics: generics
            )
            switch degeneric {
            case "AnyBidirectionalCollection": return .anyBidirectionalCollection(nestedType)
            case "AnyRandomAccessCollection": return .anyRandomAccessCollection(nestedType)
            case "Array": return .array(nestedType)
            case "ArraySlice": return .arraySlice(nestedType)
            case "AsyncDropFirstSequence": return .asyncDropFirstSequence(nestedType)
            case "AsyncDropWhileSequence": return .asyncDropWhileSequence(nestedType)
            case "AsyncFilterSequence": return .asyncFilterSequence(nestedType)
            case "AsyncPrefixSequence": return .asyncPrefixSequence(nestedType)
            case "AsyncPrefixWhileSequence": return .asyncPrefixWhileSequence(nestedType)
            case "AsyncStream": return .asyncStream(nestedType)
            case "AsyncThrowingDropWhileSequence": return .asyncThrowingDropWhileSequence(nestedType)
            case "AsyncThrowingFilterSequence": return .asyncThrowingFilterSequence(nestedType)
            case "AsyncThrowingPrefixWhileSequence": return .asyncThrowingPrefixWhileSequence(nestedType)
            case "BidirectionalCollection": return .bidirectionalCollection(nestedType)
            case "BorrowingIteratorAdapter": return .borrowingIteratorAdapter(nestedType)
            case "Clock": return .clock(nestedType)
            case "ClosedRange": return .closedRange(nestedType)
            case "Collection": return .collection(nestedType)
            case "CollectionDifference": return .collectionDifference(nestedType)
            case "CollectionOfOne": return .collectionOfOne(nestedType)
            case "ContiguousArray": return .contiguousArray(nestedType)
            case "CountableClosedRange": return .countableClosedRange(nestedType)
            case "CountablePartialRangeFrom": return .countablePartialRangeFrom(nestedType)
            case "CountableRange": return .countableRange(nestedType)
            case "DefaultIndices": return .defaultIndices(nestedType)
            case "DiscontiguousSlice": return .discontiguousSlice(nestedType)
            case "DropFirstSequence": return .dropFirstSequence(nestedType)
            case "DropWhileSequence": return .dropWhileSequence(nestedType)
            case "EmptyCollection": return .emptyCollection(nestedType)
            case "EnumeratedIterator": return .enumeratedIterator(nestedType)
            case "EnumeratedSequence": return .enumeratedSequence(nestedType)
            case "FlattenCollection": return .flattenCollection(nestedType)
            case "FlattenSequence": return .flattenSequence(nestedType)
            case "Identifiable": return .identifiable(nestedType)
            case "IndexingIterator": return .indexingIterator(nestedType)
            case "InstantProtocol": return .instantProtocol(nestedType)
            case "IteratorProtocol": return .iteratorProtocol(nestedType)
            case "IteratorSequence": return .iteratorSequence(nestedType)
            case "JoinedSequence": return .joinedSequence(nestedType)
            case "KeyedDecodingContainer": return .keyedDecodingContainer(nestedType)
            case "KeyedEncodingContainer": return .keyedEncodingContainer(nestedType)
            case "LazyCollection": return .lazyCollection(nestedType)
            case "LazyDropWhileCollection": return .lazyDropWhileCollection(nestedType)
            case "LazyDropWhileSequence": return .lazyDropWhileSequence(nestedType)
            case "LazyFilterCollection": return .lazyFilterCollection(nestedType)
            case "LazyFilterSequence": return .lazyFilterSequence(nestedType)
            case "LazyPrefixWhileCollection": return .lazyPrefixWhileCollection(nestedType)
            case "LazyPrefixWhileSequence": return .lazyPrefixWhileSequence(nestedType)
            case "LazySequence": return .lazySequence(nestedType)
            case "MemoryLayout": return .memoryLayout(nestedType)
            case "MutableCollection": return .mutableCollection(nestedType)
            case "MutableRef": return .mutableRef(nestedType)
            case "MutableSpan": return .mutableSpan(nestedType)
            case "Optional": return .optional(nestedType)
            case "OutputSpan": return .outputSpan(nestedType)
            case "PartialKeyPath": return .partialKeyPath(nestedType)
            case "PartialRangeFrom": return .partialRangeFrom(nestedType)
            case "PartialRangeThrough": return .partialRangeThrough(nestedType)
            case "PartialRangeUpTo": return .partialRangeUpTo(nestedType)
            case "PrefixSequence": return .prefixSequence(nestedType)
            case "RandomAccessCollection": return .randomAccessCollection(nestedType)
            case "RandomNumberGenerator": return .randomNumberGenerator(nestedType)
            case "Range": return .range(nestedType)
            case "RangeExpression": return .rangeExpression(nestedType)
            case "RangeReplaceableCollection": return .rangeReplaceableCollection(nestedType)
            case "RangeSet": return .rangeSet(nestedType)
            case "RawRepresentable": return .rawRepresentable(nestedType)
            case "Ref": return .ref(nestedType)
            case "Regex": return .regex(nestedType)
            case "RegexComponent": return .regexComponent(nestedType)
            case "Repeated": return .repeated(nestedType)
            case "ReversedCollection": return .reversedCollection(nestedType)
            case "SIMD16": return .simd16(nestedType)
            case "SIMD2": return .simd2(nestedType)
            case "SIMD32": return .simd32(nestedType)
            case "SIMD4": return .simd4(nestedType)
            case "SIMD64": return .simd64(nestedType)
            case "SIMD8": return .simd8(nestedType)
            case "SIMDMask": return .simdMask(nestedType)
            case "Sequence": return .sequence(nestedType)
            case "Set": return .set(nestedType)
            case "SetAlgebra": return .setAlgebra(nestedType)
            case "SetIndex": return .setIndex(nestedType)
            case "SetIterator": return .setIterator(nestedType)
            case "Slice": return .slice(nestedType)
            case "Span": return .span(nestedType)
            case "StrideThrough": return .strideThrough(nestedType)
            case "StrideThroughIterator": return .strideThroughIterator(nestedType)
            case "StrideTo": return .strideTo(nestedType)
            case "StrideToIterator": return .strideToIterator(nestedType)
            case "Strideable": return .strideable(nestedType)
            case "TaskGroup": return .taskGroup(nestedType)
            case "TaskLocal": return .taskLocal(nestedType)
            case "ThrowingDiscardingTaskGroup": return .throwingDiscardingTaskGroup(nestedType)
            case "UnfoldFirstSequence": return .unfoldFirstSequence(nestedType)
            case "UniqueArray": return .uniqueArray(nestedType)
            case "UniqueBox": return .uniqueBox(nestedType)
            case "Unmanaged": return .unmanaged(nestedType)
            case "UnsafeBufferPointer": return .unsafeBufferPointer(nestedType)
            case "UnsafeMutableBufferPointer": return .unsafeMutableBufferPointer(nestedType)
            case "UnsafeMutablePointer": return .unsafeMutablePointer(nestedType)
            case "UnsafePointer": return .unsafePointer(nestedType)
            case "UnsafeThrowingContinuation": return .unsafeThrowingContinuation(nestedType)
            default: fatalError("unsupported: \(degeneric)")
            }
        case "InlineArray":
            break // TODO: fixme
        
        // multiple generics
        case "AsyncCompactMapSequence",
            "AsyncFlatMapSequence",
            "AsyncIteratorProtocol",
            "AsyncMapSequence",
            "AsyncSequence",
            "AsyncThrowingCompactMapSequence",
            "AsyncThrowingFlatMapSequence",
            "AsyncThrowingMapSequence",
            "AsyncThrowingStream",
            "BorrowingIteratorProtocol",
            "CheckedContinuation",
            "Continuation",
            "Dictionary",
            "DictionaryIndex",
            "DictionaryIterator",
            "DictionaryLiteral",
            "KeyPath",
            "KeyValuePairs",
            "LazyMapCollection",
            "LazyMapSequence",
            "ManagedBuffer",
            "ManagedBufferPointer",
            "ReferenceWritableKeyPath",
            "Result",
            "Task",
            "ThrowingTaskGroup",
            "UnfoldSequence",
            "UnsafeContinuation",
            "WritableKeyPath",
            "Zip2Sequence"
                :
            let generics = parseGenerics(
                input: input[input.index(after: input.firstIndex(of: "<")!)..<input.index(before: input.endIndex)],
                generics: generics
            )
            switch degeneric {
            case "AsyncCompactMapSequence": return .asyncCompactMapSequence(base: generics[0], elementOfResult: generics[1])
            case "AsyncFlatMapSequence": return .asyncFlatMapSequence(base: generics[0], segmentOfResult: generics[1])
            case "AsyncIteratorProtocol": return .asyncIteratorProtocol(element: generics[0], failure: generics[1])
            case "AsyncMapSequence": return .asyncMapSequence(base: generics[0], transformed: generics[1])
            case "AsyncSequence": return .asyncSequence(element: generics[0], failure: generics[1])
            case "AsyncThrowingCompactMapSequence": return .asyncThrowingCompactMapSequence(base: generics[0], elementOfResult: generics[1])
            case "AsyncThrowingFlatMapSequence": return .asyncThrowingFlatMapSequence(base: generics[0], segmentOfResult: generics[1])
            case "AsyncThrowingMapSequence": return .asyncThrowingMapSequence(base: generics[0], transformed: generics[1])
            case "AsyncThrowingStream": return .asyncThrowingStream(element: generics[0], failure: generics[1])
            case "BorrowingIteratorProtocol": return .borrowingIteratorProtocol(element: generics[0], failure: generics[1])
            case "CheckedContinuation": return .checkedContinuation(t: generics[0], e: generics[1])
            case "Continuation": return .continuation(success: generics[0], failure: generics[1])
            case "Dictionary": return .dictionary(key: generics[0], value: generics[1])
            case "DictionaryIndex": return .dictionaryIndex(key: generics[0], value: generics[1])
            case "DictionaryIterator": return .dictionaryIterator(key: generics[0], value: generics[1])
            case "DictionaryLiteral": return .dictionaryLiteral(key: generics[0], value: generics[1])
            case "KeyPath": return .keyPath(root: generics[0], value: generics[1])
            case "KeyValuePairs": return .keyValuePairs(key: generics[0], value: generics[1])
            case "LazyMapCollection": return .lazyMapCollection(t: generics[0], u: generics[1])
            case "LazyMapSequence": return .lazyMapSequence(base: generics[0], element: generics[1])
            case "ManagedBuffer": return .managedBuffer(header: generics[0], element: generics[1])
            case "ManagedBufferPointer": return .managedBufferPointer(header: generics[0], element: generics[1])
            case "ReferenceWritableKeyPath": return .referenceWritableKeyPath(root: generics[0], value: generics[1])
            case "Result": return .result(success: generics[0], failure: generics[1])
            case "Task": return .task(success: generics[0], failure: generics[1])
            case "ThrowingTaskGroup": return .throwingTaskGroup(childTaskResult: generics[0], failure: generics[1])
            case "UnfoldSequence": return .unfoldSequence(element: generics[0], state: generics[1])
            case "UnsafeContinuation": return .unsafeContinuation(t: generics[0], e: generics[1])
            case "WritableKeyPath": return .writableKeyPath(root: generics[0], value: generics[1])
            case "Zip2Sequence": return .zip2Sequence(sequence1: generics[0], sequence2: generics[1])
            default: fatalError("unsupported: \(degeneric)")
            }
        default:
            if input.first == "[" && input.last == "]" {
                if input.contains(":") {
                    // dictionary
                } else if input.contains(" of ") {
                    let slices = input[input.index(after: input.startIndex)..<input.index(before: input.endIndex)].split(separator: " of ")
                    let sizeSlice = slices[0]
                    let elementSlice = slices[1]
                    if let size = Int(sizeSlice) {
                        let elementType = parseLiteralType(input: elementSlice, generics: generics)
                        return .inlineArray(count: size, element: elementType)
                    } else {
                        fatalError("unsupported: \(input)")
                    }
                } else {
                    let nestedType = parseLiteralType(
                        input: input[input.index(after: input.startIndex)..<input.index(before: input.endIndex)],
                        generics: generics
                    )
                    return .array(nestedType)
                }
            }
        }
        return nil
    }
}