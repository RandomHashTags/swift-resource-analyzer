// DO NOT MANUALLY EDIT!
//
// GENERATED 2026-12-09 00:57:22 +0000

extension StandardLibraryLiteralType {
    package var namespace: String {
        switch self {
        case .actor: "Actor"
        case .additiveArithmetic: "AdditiveArithmetic"
        case .any: "Any"
        case .anyBidirectionalCollection(let element): genericNamespace(key: "AnyBidirectionalCollection", element)
        case .anyClass: "AnyClass"
        case .anyCollection: "AnyCollection"
        case .anyHashable: "AnyHashable"
        case .anyIndex: "AnyIndex"
        case .anyIterator: "AnyIterator"
        case .anyKeyPath: "AnyKeyPath"
        case .anyObject: "AnyObject"
        case .anyRandomAccessCollection(let element): genericNamespace(key: "AnyRandomAccessCollection", element)
        case .anyRegexOutput: "AnyRegexOutput"
        case .anySequence: "AnySequence"
        case .array(let element): genericNamespace(key: "Array", element)
        case .arraySlice(let element): genericNamespace(key: "ArraySlice", element)
        case .asyncCompactMapSequence(let base, let elementOfResult): genericNamespace(key: "AsyncCompactMapSequence", base, elementOfResult)
        case .asyncDropFirstSequence(let base): genericNamespace(key: "AsyncDropFirstSequence", base)
        case .asyncDropWhileSequence(let base): genericNamespace(key: "AsyncDropWhileSequence", base)
        case .asyncFilterSequence(let base): genericNamespace(key: "AsyncFilterSequence", base)
        case .asyncFlatMapSequence(let base, let segmentOfResult): genericNamespace(key: "AsyncFlatMapSequence", base, segmentOfResult)
        case .asyncIteratorProtocol(let element, let failure): genericNamespace(key: "AsyncIteratorProtocol", element, failure)
        case .asyncMapSequence(let base, let transformed): genericNamespace(key: "AsyncMapSequence", base, transformed)
        case .asyncPrefixSequence(let base): genericNamespace(key: "AsyncPrefixSequence", base)
        case .asyncPrefixWhileSequence(let base): genericNamespace(key: "AsyncPrefixWhileSequence", base)
        case .asyncSequence(let element, let failure): genericNamespace(key: "AsyncSequence", element, failure)
        case .asyncStream(let element): genericNamespace(key: "AsyncStream", element)
        case .asyncThrowingCompactMapSequence(let base, let elementOfResult): genericNamespace(key: "AsyncThrowingCompactMapSequence", base, elementOfResult)
        case .asyncThrowingDropWhileSequence(let base): genericNamespace(key: "AsyncThrowingDropWhileSequence", base)
        case .asyncThrowingFilterSequence(let base): genericNamespace(key: "AsyncThrowingFilterSequence", base)
        case .asyncThrowingFlatMapSequence(let base, let segmentOfResult): genericNamespace(key: "AsyncThrowingFlatMapSequence", base, segmentOfResult)
        case .asyncThrowingMapSequence(let base, let transformed): genericNamespace(key: "AsyncThrowingMapSequence", base, transformed)
        case .asyncThrowingPrefixWhileSequence(let base): genericNamespace(key: "AsyncThrowingPrefixWhileSequence", base)
        case .asyncThrowingStream(let element, let failure): genericNamespace(key: "AsyncThrowingStream", element, failure)
        case .bidirectionalCollection(let element): genericNamespace(key: "BidirectionalCollection", element)
        case .binaryFloatingPoint: "BinaryFloatingPoint"
        case .binaryInteger: "BinaryInteger"
        case .bitwiseCopyable: "BitwiseCopyable"
        case .bool: "Bool"
        case .booleanLiteralType: "BooleanLiteralType"
        case .borrowingIteratorAdapter(let iterator): genericNamespace(key: "BorrowingIteratorAdapter", iterator)
        case .borrowingIteratorProtocol(let element, let failure): genericNamespace(key: "BorrowingIteratorProtocol", element, failure)
        case .byteOrder: "ByteOrder"
        case .cBool: "CBool"
        case .cChar: "CChar"
        case .cChar16: "CChar16"
        case .cChar32: "CChar32"
        case .cChar8: "CChar8"
        case .cDouble: "CDouble"
        case .cFloat: "CFloat"
        case .cFloat16: "CFloat16"
        case .cInt: "CInt"
        case .cLong: "CLong"
        case .cLongDouble: "CLongDouble"
        case .cLongLong: "CLongLong"
        case .cShort: "CShort"
        case .cSignedChar: "CSignedChar"
        case .cUnsignedChar: "CUnsignedChar"
        case .cUnsignedInt: "CUnsignedInt"
        case .cUnsignedLong: "CUnsignedLong"
        case .cUnsignedLongLong: "CUnsignedLongLong"
        case .cUnsignedShort: "CUnsignedShort"
        case .cVaListPointer: "CVaListPointer"
        case .cVarArg: "CVarArg"
        case .cWideChar: "CWideChar"
        case .cancellationError: "CancellationError"
        case .caseIterable: "CaseIterable"
        case .character: "Character"
        case .checkedContinuation(let t, let e): genericNamespace(key: "CheckedContinuation", t, e)
        case .clock(let duration): genericNamespace(key: "Clock", duration)
        case .closedRange(let bound): genericNamespace(key: "ClosedRange", bound)
        case .codable: "Codable"
        case .codingKey: "CodingKey"
        case .codingKeyRepresentable: "CodingKeyRepresentable"
        case .codingUserInfoKey: "CodingUserInfoKey"
        case .collection(let element): genericNamespace(key: "Collection", element)
        case .collectionDifference(let changeElement): genericNamespace(key: "CollectionDifference", changeElement)
        case .collectionOfOne(let element): genericNamespace(key: "CollectionOfOne", element)
        case .commandLine: "CommandLine"
        case .comparable: "Comparable"
        case .contiguousArray(let element): genericNamespace(key: "ContiguousArray", element)
        case .continuation(let success, let failure): genericNamespace(key: "Continuation", success, failure)
        case .continuousClock: "ContinuousClock"
        case .convertibleFromBytes: "ConvertibleFromBytes"
        case .convertibleToBytes: "ConvertibleToBytes"
        case .copyable: "Copyable"
        case .countableClosedRange(let bound): genericNamespace(key: "CountableClosedRange", bound)
        case .countablePartialRangeFrom(let bound): genericNamespace(key: "CountablePartialRangeFrom", bound)
        case .countableRange(let bound): genericNamespace(key: "CountableRange", bound)
        case .customConsumingRegexComponent: "CustomConsumingRegexComponent"
        case .customDebugStringConvertible: "CustomDebugStringConvertible"
        case .customLeafReflectable: "CustomLeafReflectable"
        case .customPlaygroundDisplayConvertible: "CustomPlaygroundDisplayConvertible"
        case .customReflectable: "CustomReflectable"
        case .customStringConvertible: "CustomStringConvertible"
        case .decodable: "Decodable"
        case .decoder: "Decoder"
        case .decodingError: "DecodingError"
        case .defaultIndices(let elements): genericNamespace(key: "DefaultIndices", elements)
        case .defaultStringInterpolation: "DefaultStringInterpolation"
        case .dictionary(let key, let value): genericNamespace(key: "Dictionary", key, value)
        case .dictionaryIndex(let key, let value): genericNamespace(key: "DictionaryIndex", key, value)
        case .dictionaryIterator(let key, let value): genericNamespace(key: "DictionaryIterator", key, value)
        case .dictionaryLiteral(let key, let value): genericNamespace(key: "DictionaryLiteral", key, value)
        case .discardingTaskGroup: "DiscardingTaskGroup"
        case .discontiguousSlice(let base): genericNamespace(key: "DiscontiguousSlice", base)
        case .double: "Double"
        case .dropFirstSequence(let base): genericNamespace(key: "DropFirstSequence", base)
        case .dropWhileSequence(let base): genericNamespace(key: "DropWhileSequence", base)
        case .duration: "Duration"
        case .durationProtocol: "DurationProtocol"
        case .emptyCollection(let element): genericNamespace(key: "EmptyCollection", element)
        case .encodable: "Encodable"
        case .encoder: "Encoder"
        case .encodingError: "EncodingError"
        case .enumeratedIterator(let t): genericNamespace(key: "EnumeratedIterator", t)
        case .enumeratedSequence(let base): genericNamespace(key: "EnumeratedSequence", base)
        case .equatable: "Equatable"
        case .error: "Error"
        case .escapable: "Escapable"
        case .executor: "Executor"
        case .executorJob: "ExecutorJob"
        case .expressibleByArrayLiteral: "ExpressibleByArrayLiteral"
        case .expressibleByBooleanLiteral: "ExpressibleByBooleanLiteral"
        case .expressibleByDictionaryLiteral: "ExpressibleByDictionaryLiteral"
        case .expressibleByExtendedGraphemeClusterLiteral: "ExpressibleByExtendedGraphemeClusterLiteral"
        case .expressibleByFloatLiteral: "ExpressibleByFloatLiteral"
        case .expressibleByIntegerLiteral: "ExpressibleByIntegerLiteral"
        case .expressibleByNilLiteral: "ExpressibleByNilLiteral"
        case .expressibleByStringInterpolation: "ExpressibleByStringInterpolation"
        case .expressibleByStringLiteral: "ExpressibleByStringLiteral"
        case .expressibleByUnicodeScalarLiteral: "ExpressibleByUnicodeScalarLiteral"
        case .extendedGraphemeClusterType: "ExtendedGraphemeClusterType"
        case .fixedWidthInteger: "FixedWidthInteger"
        case .flattenCollection(let t): genericNamespace(key: "FlattenCollection", t)
        case .flattenSequence(let base): genericNamespace(key: "FlattenSequence", base)
        case .float: "Float"
        case .float16: "Float16"
        case .float32: "Float32"
        case .float64: "Float64"
        case .float80: "Float80"
        case .floatLiteralType: "FloatLiteralType"
        case .floatingPoint: "FloatingPoint"
        case .floatingPointClassification: "FloatingPointClassification"
        case .floatingPointRoundingRule: "FloatingPointRoundingRule"
        case .floatingPointSign: "FloatingPointSign"
        case .fullyInhabited: "FullyInhabited"
        case .globalActor: "GlobalActor"
        case .hashable: "Hashable"
        case .hasher: "Hasher"
        case .identifiable(let iD): genericNamespace(key: "Identifiable", iD)
        case .indexingIterator(let elements): genericNamespace(key: "IndexingIterator", elements)
        case .inlineArray(let count, let element): "InlineArray<\(count), \(element.namespace ?? "Void")>"
        case .instantProtocol(let duration): genericNamespace(key: "InstantProtocol", duration)
        case .int: "Int"
        case .int128: "Int128"
        case .int16: "Int16"
        case .int32: "Int32"
        case .int64: "Int64"
        case .int8: "Int8"
        case .integerLiteralType: "IntegerLiteralType"
        case .iterable: "Iterable"
        case .iteratorProtocol(let element): genericNamespace(key: "IteratorProtocol", element)
        case .iteratorSequence(let base): genericNamespace(key: "IteratorSequence", base)
        case .job: "Job"
        case .jobPriority: "JobPriority"
        case .joinedSequence(let base): genericNamespace(key: "JoinedSequence", base)
        case .keyPath(let root, let value): genericNamespace(key: "KeyPath", root, value)
        case .keyValuePairs(let key, let value): genericNamespace(key: "KeyValuePairs", key, value)
        case .keyedDecodingContainer(let k): genericNamespace(key: "KeyedDecodingContainer", k)
        case .keyedDecodingContainerProtocol: "KeyedDecodingContainerProtocol"
        case .keyedEncodingContainer(let k): genericNamespace(key: "KeyedEncodingContainer", k)
        case .keyedEncodingContainerProtocol: "KeyedEncodingContainerProtocol"
        case .lazyCollection(let t): genericNamespace(key: "LazyCollection", t)
        case .lazyCollectionProtocol: "LazyCollectionProtocol"
        case .lazyDropWhileCollection(let t): genericNamespace(key: "LazyDropWhileCollection", t)
        case .lazyDropWhileSequence(let base): genericNamespace(key: "LazyDropWhileSequence", base)
        case .lazyFilterCollection(let t): genericNamespace(key: "LazyFilterCollection", t)
        case .lazyFilterSequence(let base): genericNamespace(key: "LazyFilterSequence", base)
        case .lazyMapCollection(let t, let u): genericNamespace(key: "LazyMapCollection", t, u)
        case .lazyMapSequence(let base, let element): genericNamespace(key: "LazyMapSequence", base, element)
        case .lazyPrefixWhileCollection(let t): genericNamespace(key: "LazyPrefixWhileCollection", t)
        case .lazyPrefixWhileSequence(let base): genericNamespace(key: "LazyPrefixWhileSequence", base)
        case .lazySequence(let base): genericNamespace(key: "LazySequence", base)
        case .lazySequenceProtocol: "LazySequenceProtocol"
        case .losslessStringConvertible: "LosslessStringConvertible"
        case .mainActor: "MainActor"
        case .managedBuffer(let header, let element): genericNamespace(key: "ManagedBuffer", header, element)
        case .managedBufferPointer(let header, let element): genericNamespace(key: "ManagedBufferPointer", header, element)
        case .memoryLayout(let t): genericNamespace(key: "MemoryLayout", t)
        case .mirror: "Mirror"
        case .mirrorPath: "MirrorPath"
        case .mutableCollection(let element): genericNamespace(key: "MutableCollection", element)
        case .mutableRawSpan: "MutableRawSpan"
        case .mutableRef(let value): genericNamespace(key: "MutableRef", value)
        case .mutableSpan(let element): genericNamespace(key: "MutableSpan", element)
        case .never: "Never"
        case .numeric: "Numeric"
        case .objectIdentifier: "ObjectIdentifier"
        case .opaquePointer: "OpaquePointer"
        case .optionSet: "OptionSet"
        case .optional(let wrapped): genericNamespace(key: "Optional", wrapped)
        case .outputRawSpan: "OutputRawSpan"
        case .outputSpan(let element): genericNamespace(key: "OutputSpan", element)
        case .partialAsyncTask: "PartialAsyncTask"
        case .partialKeyPath(let root): genericNamespace(key: "PartialKeyPath", root)
        case .partialRangeFrom(let bound): genericNamespace(key: "PartialRangeFrom", bound)
        case .partialRangeThrough(let bound): genericNamespace(key: "PartialRangeThrough", bound)
        case .partialRangeUpTo(let bound): genericNamespace(key: "PartialRangeUpTo", bound)
        case .playgroundQuickLook: "PlaygroundQuickLook"
        case .prefixSequence(let base): genericNamespace(key: "PrefixSequence", base)
        case .randomAccessCollection(let element): genericNamespace(key: "RandomAccessCollection", element)
        case .randomNumberGenerator(let element): genericNamespace(key: "RandomNumberGenerator", element)
        case .range(let bound): genericNamespace(key: "Range", bound)
        case .rangeExpression(let bound): genericNamespace(key: "RangeExpression", bound)
        case .rangeReplaceableCollection(let element): genericNamespace(key: "RangeReplaceableCollection", element)
        case .rangeSet(let bound): genericNamespace(key: "RangeSet", bound)
        case .rawRepresentable(let rawValue): genericNamespace(key: "RawRepresentable", rawValue)
        case .rawSpan: "RawSpan"
        case .ref(let value): genericNamespace(key: "Ref", value)
        case .referenceWritableKeyPath(let root, let value): genericNamespace(key: "ReferenceWritableKeyPath", root, value)
        case .regex(let output): genericNamespace(key: "Regex", output)
        case .regexComponent(let regexOutput): genericNamespace(key: "RegexComponent", regexOutput)
        case .regexRepetitionBehavior: "RegexRepetitionBehavior"
        case .regexSemanticLevel: "RegexSemanticLevel"
        case .regexWordBoundaryKind: "RegexWordBoundaryKind"
        case .repeated(let element): genericNamespace(key: "Repeated", element)
        case .result(let success, let failure): genericNamespace(key: "Result", success, failure)
        case .reversedCollection(let base): genericNamespace(key: "ReversedCollection", base)
        case .simd: "SIMD"
        case .simd16(let scalar): genericNamespace(key: "SIMD16", scalar)
        case .simd2(let scalar): genericNamespace(key: "SIMD2", scalar)
        case .simd32(let scalar): genericNamespace(key: "SIMD32", scalar)
        case .simd4(let scalar): genericNamespace(key: "SIMD4", scalar)
        case .simd64(let scalar): genericNamespace(key: "SIMD64", scalar)
        case .simd8(let scalar): genericNamespace(key: "SIMD8", scalar)
        case .simdMask(let storage): genericNamespace(key: "SIMDMask", storage)
        case .simdScalar: "SIMDScalar"
        case .simdStorage: "SIMDStorage"
        case .sendable: "Sendable"
        case .sendableMetatype: "SendableMetatype"
        case .sequence(let element): genericNamespace(key: "Sequence", element)
        case .serialExecutor: "SerialExecutor"
        case .set(let element): genericNamespace(key: "Set", element)
        case .setAlgebra(let element): genericNamespace(key: "SetAlgebra", element)
        case .setIndex(let element): genericNamespace(key: "SetIndex", element)
        case .setIterator(let element): genericNamespace(key: "SetIterator", element)
        case .signedInteger: "SignedInteger"
        case .signedNumeric: "SignedNumeric"
        case .singleValueDecodingContainer: "SingleValueDecodingContainer"
        case .singleValueEncodingContainer: "SingleValueEncodingContainer"
        case .slice(let base): genericNamespace(key: "Slice", base)
        case .span(let element): genericNamespace(key: "Span", element)
        case .staticBigInt: "StaticBigInt"
        case .staticString: "StaticString"
        case .strideThrough(let element): genericNamespace(key: "StrideThrough", element)
        case .strideThroughIterator(let element): genericNamespace(key: "StrideThroughIterator", element)
        case .strideTo(let element): genericNamespace(key: "StrideTo", element)
        case .strideToIterator(let element): genericNamespace(key: "StrideToIterator", element)
        case .strideable(let stride): genericNamespace(key: "Strideable", stride)
        case .string: "String"
        case .stringInterpolationProtocol: "StringInterpolationProtocol"
        case .stringLiteralType: "StringLiteralType"
        case .stringProtocol: "StringProtocol"
        case .substring: "Substring"
        case .suspendingClock: "SuspendingClock"
        case .systemRandomNumberGenerator: "SystemRandomNumberGenerator"
        case .task(let success, let failure): genericNamespace(key: "Task", success, failure)
        case .taskExecutor: "TaskExecutor"
        case .taskGroup(let childTaskResult): genericNamespace(key: "TaskGroup", childTaskResult)
        case .taskLocal(let value): genericNamespace(key: "TaskLocal", value)
        case .taskPriority: "TaskPriority"
        case .textOutputStream: "TextOutputStream"
        case .textOutputStreamable: "TextOutputStreamable"
        case .throwingDiscardingTaskGroup(let failure): genericNamespace(key: "ThrowingDiscardingTaskGroup", failure)
        case .throwingTaskGroup(let childTaskResult, let failure): genericNamespace(key: "ThrowingTaskGroup", childTaskResult, failure)
        case .uint: "UInt"
        case .uint128: "UInt128"
        case .uint16: "UInt16"
        case .uint32: "UInt32"
        case .uint64: "UInt64"
        case .uint8: "UInt8"
        case .utf8Span: "UTF8Span"
        case .unboundedRange: "UnboundedRange"
        case .unboundedRange_: "UnboundedRange_"
        case .unfoldFirstSequence(let t): genericNamespace(key: "UnfoldFirstSequence", t)
        case .unfoldSequence(let element, let state): genericNamespace(key: "UnfoldSequence", element, state)
        case .unicode: "Unicode"
        case .unicodeCodec: "UnicodeCodec"
        case .unicodeDecodingResult: "UnicodeDecodingResult"
        case .unicodeScalarType: "UnicodeScalarType"
        case .uniqueArray(let element): genericNamespace(key: "UniqueArray", element)
        case .uniqueBox(let value): genericNamespace(key: "UniqueBox", value)
        case .unkeyedDecodingContainer: "UnkeyedDecodingContainer"
        case .unkeyedEncodingContainer: "UnkeyedEncodingContainer"
        case .unmanaged(let instance): genericNamespace(key: "Unmanaged", instance)
        case .unownedJob: "UnownedJob"
        case .unownedSerialExecutor: "UnownedSerialExecutor"
        case .unownedTaskExecutor: "UnownedTaskExecutor"
        case .unsafeBufferPointer(let element): genericNamespace(key: "UnsafeBufferPointer", element)
        case .unsafeContinuation(let t, let e): genericNamespace(key: "UnsafeContinuation", t, e)
        case .unsafeCurrentTask: "UnsafeCurrentTask"
        case .unsafeMutableBufferPointer(let element): genericNamespace(key: "UnsafeMutableBufferPointer", element)
        case .unsafeMutablePointer(let pointee): genericNamespace(key: "UnsafeMutablePointer", pointee)
        case .unsafeMutableRawBufferPointer: "UnsafeMutableRawBufferPointer"
        case .unsafeMutableRawPointer: "UnsafeMutableRawPointer"
        case .unsafePointer(let pointee): genericNamespace(key: "UnsafePointer", pointee)
        case .unsafeRawBufferPointer: "UnsafeRawBufferPointer"
        case .unsafeRawPointer: "UnsafeRawPointer"
        case .unsafeThrowingContinuation(let t): genericNamespace(key: "UnsafeThrowingContinuation", t)
        case .unsignedInteger: "UnsignedInteger"
        case .void: "Void"
        case .writableKeyPath(let root, let value): genericNamespace(key: "WritableKeyPath", root, value)
        case .zip2Sequence(let sequence1, let sequence2): genericNamespace(key: "Zip2Sequence", sequence1, sequence2)
        case ._SwiftContext: "_SwiftContext"
        }
    }

    private func genericNamespace(
        key: String,
        _ literals: LiteralType...
    ) -> String {
        let generics = literals.map({
            guard let ns = $0.namespace else { fatalError("unsupported: \(self)") }
            return ns
        }).joined(separator: ", ")
        return "\(key)<\(generics)>"
    }
}