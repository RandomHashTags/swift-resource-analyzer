// DO NOT MANUALLY EDIT!
//
// GENERATED 2026-12-09 00:56:47 +0000

extension StandardLibraryLiteralType {
    package var namespace: String {
        switch self {
        case .actor: return "Actor"
        case .additiveArithmetic: return "AdditiveArithmetic"
        case .any: return "Any"
        case .anyBidirectionalCollection(let element): return genericNamespace(key: "AnyBidirectionalCollection", element)
        case .anyClass: return "AnyClass"
        case .anyCollection: return "AnyCollection"
        case .anyHashable: return "AnyHashable"
        case .anyIndex: return "AnyIndex"
        case .anyIterator: return "AnyIterator"
        case .anyKeyPath: return "AnyKeyPath"
        case .anyObject: return "AnyObject"
        case .anyRandomAccessCollection(let element): return genericNamespace(key: "AnyRandomAccessCollection", element)
        case .anyRegexOutput: return "AnyRegexOutput"
        case .anySequence: return "AnySequence"
        case .array(let element): return genericNamespace(key: "Array", element)
        case .arraySlice(let element): return genericNamespace(key: "ArraySlice", element)
        case .asyncCompactMapSequence(let base, let elementOfResult): return genericNamespace(key: "AsyncCompactMapSequence", base, elementOfResult)
        case .asyncDropFirstSequence(let base): return genericNamespace(key: "AsyncDropFirstSequence", base)
        case .asyncDropWhileSequence(let base): return genericNamespace(key: "AsyncDropWhileSequence", base)
        case .asyncFilterSequence(let base): return genericNamespace(key: "AsyncFilterSequence", base)
        case .asyncFlatMapSequence(let base, let segmentOfResult): return genericNamespace(key: "AsyncFlatMapSequence", base, segmentOfResult)
        case .asyncIteratorProtocol(let element, let failure): return genericNamespace(key: "AsyncIteratorProtocol", element, failure)
        case .asyncMapSequence(let base, let transformed): return genericNamespace(key: "AsyncMapSequence", base, transformed)
        case .asyncPrefixSequence(let base): return genericNamespace(key: "AsyncPrefixSequence", base)
        case .asyncPrefixWhileSequence(let base): return genericNamespace(key: "AsyncPrefixWhileSequence", base)
        case .asyncSequence(let element, let failure): return genericNamespace(key: "AsyncSequence", element, failure)
        case .asyncStream(let element): return genericNamespace(key: "AsyncStream", element)
        case .asyncThrowingCompactMapSequence(let base, let elementOfResult): return genericNamespace(key: "AsyncThrowingCompactMapSequence", base, elementOfResult)
        case .asyncThrowingDropWhileSequence(let base): return genericNamespace(key: "AsyncThrowingDropWhileSequence", base)
        case .asyncThrowingFilterSequence(let base): return genericNamespace(key: "AsyncThrowingFilterSequence", base)
        case .asyncThrowingFlatMapSequence(let base, let segmentOfResult): return genericNamespace(key: "AsyncThrowingFlatMapSequence", base, segmentOfResult)
        case .asyncThrowingMapSequence(let base, let transformed): return genericNamespace(key: "AsyncThrowingMapSequence", base, transformed)
        case .asyncThrowingPrefixWhileSequence(let base): return genericNamespace(key: "AsyncThrowingPrefixWhileSequence", base)
        case .asyncThrowingStream(let element, let failure): return genericNamespace(key: "AsyncThrowingStream", element, failure)
        case .bidirectionalCollection(let element): return genericNamespace(key: "BidirectionalCollection", element)
        case .binaryFloatingPoint: return "BinaryFloatingPoint"
        case .binaryInteger: return "BinaryInteger"
        case .bitwiseCopyable: return "BitwiseCopyable"
        case .bool: return "Bool"
        case .booleanLiteralType: return "BooleanLiteralType"
        case .borrowingIteratorAdapter(let iterator): return genericNamespace(key: "BorrowingIteratorAdapter", iterator)
        case .borrowingIteratorProtocol(let element, let failure): return genericNamespace(key: "BorrowingIteratorProtocol", element, failure)
        case .byteOrder: return "ByteOrder"
        case .cBool: return "CBool"
        case .cChar: return "CChar"
        case .cChar16: return "CChar16"
        case .cChar32: return "CChar32"
        case .cChar8: return "CChar8"
        case .cDouble: return "CDouble"
        case .cFloat: return "CFloat"
        case .cFloat16: return "CFloat16"
        case .cInt: return "CInt"
        case .cLong: return "CLong"
        case .cLongDouble: return "CLongDouble"
        case .cLongLong: return "CLongLong"
        case .cShort: return "CShort"
        case .cSignedChar: return "CSignedChar"
        case .cUnsignedChar: return "CUnsignedChar"
        case .cUnsignedInt: return "CUnsignedInt"
        case .cUnsignedLong: return "CUnsignedLong"
        case .cUnsignedLongLong: return "CUnsignedLongLong"
        case .cUnsignedShort: return "CUnsignedShort"
        case .cVaListPointer: return "CVaListPointer"
        case .cVarArg: return "CVarArg"
        case .cWideChar: return "CWideChar"
        case .cancellationError: return "CancellationError"
        case .caseIterable: return "CaseIterable"
        case .character: return "Character"
        case .checkedContinuation(let t, let e): return genericNamespace(key: "CheckedContinuation", t, e)
        case .clock(let duration): return genericNamespace(key: "Clock", duration)
        case .closedRange(let bound): return genericNamespace(key: "ClosedRange", bound)
        case .codable: return "Codable"
        case .codingKey: return "CodingKey"
        case .codingKeyRepresentable: return "CodingKeyRepresentable"
        case .codingUserInfoKey: return "CodingUserInfoKey"
        case .collection(let element): return genericNamespace(key: "Collection", element)
        case .collectionDifference(let changeElement): return genericNamespace(key: "CollectionDifference", changeElement)
        case .collectionOfOne(let element): return genericNamespace(key: "CollectionOfOne", element)
        case .commandLine: return "CommandLine"
        case .comparable: return "Comparable"
        case .contiguousArray(let element): return genericNamespace(key: "ContiguousArray", element)
        case .continuation(let success, let failure): return genericNamespace(key: "Continuation", success, failure)
        case .continuousClock: return "ContinuousClock"
        case .convertibleFromBytes: return "ConvertibleFromBytes"
        case .convertibleToBytes: return "ConvertibleToBytes"
        case .copyable: return "Copyable"
        case .countableClosedRange(let bound): return genericNamespace(key: "CountableClosedRange", bound)
        case .countablePartialRangeFrom(let bound): return genericNamespace(key: "CountablePartialRangeFrom", bound)
        case .countableRange(let bound): return genericNamespace(key: "CountableRange", bound)
        case .customConsumingRegexComponent: return "CustomConsumingRegexComponent"
        case .customDebugStringConvertible: return "CustomDebugStringConvertible"
        case .customLeafReflectable: return "CustomLeafReflectable"
        case .customPlaygroundDisplayConvertible: return "CustomPlaygroundDisplayConvertible"
        case .customReflectable: return "CustomReflectable"
        case .customStringConvertible: return "CustomStringConvertible"
        case .decodable: return "Decodable"
        case .decoder: return "Decoder"
        case .decodingError: return "DecodingError"
        case .defaultIndices(let elements): return genericNamespace(key: "DefaultIndices", elements)
        case .defaultStringInterpolation: return "DefaultStringInterpolation"
        case .dictionary(let key, let value): return genericNamespace(key: "Dictionary", key, value)
        case .dictionaryIndex(let key, let value): return genericNamespace(key: "DictionaryIndex", key, value)
        case .dictionaryIterator(let key, let value): return genericNamespace(key: "DictionaryIterator", key, value)
        case .dictionaryLiteral(let key, let value): return genericNamespace(key: "DictionaryLiteral", key, value)
        case .discardingTaskGroup: return "DiscardingTaskGroup"
        case .discontiguousSlice(let base): return genericNamespace(key: "DiscontiguousSlice", base)
        case .double: return "Double"
        case .dropFirstSequence(let base): return genericNamespace(key: "DropFirstSequence", base)
        case .dropWhileSequence(let base): return genericNamespace(key: "DropWhileSequence", base)
        case .duration: return "Duration"
        case .durationProtocol: return "DurationProtocol"
        case .emptyCollection(let element): return genericNamespace(key: "EmptyCollection", element)
        case .encodable: return "Encodable"
        case .encoder: return "Encoder"
        case .encodingError: return "EncodingError"
        case .enumeratedIterator(let t): return genericNamespace(key: "EnumeratedIterator", t)
        case .enumeratedSequence(let base): return genericNamespace(key: "EnumeratedSequence", base)
        case .equatable: return "Equatable"
        case .error: return "Error"
        case .escapable: return "Escapable"
        case .executor: return "Executor"
        case .executorJob: return "ExecutorJob"
        case .expressibleByArrayLiteral: return "ExpressibleByArrayLiteral"
        case .expressibleByBooleanLiteral: return "ExpressibleByBooleanLiteral"
        case .expressibleByDictionaryLiteral: return "ExpressibleByDictionaryLiteral"
        case .expressibleByExtendedGraphemeClusterLiteral: return "ExpressibleByExtendedGraphemeClusterLiteral"
        case .expressibleByFloatLiteral: return "ExpressibleByFloatLiteral"
        case .expressibleByIntegerLiteral: return "ExpressibleByIntegerLiteral"
        case .expressibleByNilLiteral: return "ExpressibleByNilLiteral"
        case .expressibleByStringInterpolation: return "ExpressibleByStringInterpolation"
        case .expressibleByStringLiteral: return "ExpressibleByStringLiteral"
        case .expressibleByUnicodeScalarLiteral: return "ExpressibleByUnicodeScalarLiteral"
        case .extendedGraphemeClusterType: return "ExtendedGraphemeClusterType"
        case .fixedWidthInteger: return "FixedWidthInteger"
        case .flattenCollection(let t): return genericNamespace(key: "FlattenCollection", t)
        case .flattenSequence(let base): return genericNamespace(key: "FlattenSequence", base)
        case .float: return "Float"
        case .float16: return "Float16"
        case .float32: return "Float32"
        case .float64: return "Float64"
        case .float80: return "Float80"
        case .floatLiteralType: return "FloatLiteralType"
        case .floatingPoint: return "FloatingPoint"
        case .floatingPointClassification: return "FloatingPointClassification"
        case .floatingPointRoundingRule: return "FloatingPointRoundingRule"
        case .floatingPointSign: return "FloatingPointSign"
        case .fullyInhabited: return "FullyInhabited"
        case .globalActor: return "GlobalActor"
        case .hashable: return "Hashable"
        case .hasher: return "Hasher"
        case .identifiable(let iD): return genericNamespace(key: "Identifiable", iD)
        case .indexingIterator(let elements): return genericNamespace(key: "IndexingIterator", elements)
        case .inlineArray(let count, let element): return "InlineArray<\(count), \(element.namespace ?? "Void")>"
        case .instantProtocol(let duration): return genericNamespace(key: "InstantProtocol", duration)
        case .int: return "Int"
        case .int128: return "Int128"
        case .int16: return "Int16"
        case .int32: return "Int32"
        case .int64: return "Int64"
        case .int8: return "Int8"
        case .integerLiteralType: return "IntegerLiteralType"
        case .iterable: return "Iterable"
        case .iteratorProtocol(let element): return genericNamespace(key: "IteratorProtocol", element)
        case .iteratorSequence(let base): return genericNamespace(key: "IteratorSequence", base)
        case .job: return "Job"
        case .jobPriority: return "JobPriority"
        case .joinedSequence(let base): return genericNamespace(key: "JoinedSequence", base)
        case .keyPath(let root, let value): return genericNamespace(key: "KeyPath", root, value)
        case .keyValuePairs(let key, let value): return genericNamespace(key: "KeyValuePairs", key, value)
        case .keyedDecodingContainer(let k): return genericNamespace(key: "KeyedDecodingContainer", k)
        case .keyedDecodingContainerProtocol: return "KeyedDecodingContainerProtocol"
        case .keyedEncodingContainer(let k): return genericNamespace(key: "KeyedEncodingContainer", k)
        case .keyedEncodingContainerProtocol: return "KeyedEncodingContainerProtocol"
        case .lazyCollection(let t): return genericNamespace(key: "LazyCollection", t)
        case .lazyCollectionProtocol: return "LazyCollectionProtocol"
        case .lazyDropWhileCollection(let t): return genericNamespace(key: "LazyDropWhileCollection", t)
        case .lazyDropWhileSequence(let base): return genericNamespace(key: "LazyDropWhileSequence", base)
        case .lazyFilterCollection(let t): return genericNamespace(key: "LazyFilterCollection", t)
        case .lazyFilterSequence(let base): return genericNamespace(key: "LazyFilterSequence", base)
        case .lazyMapCollection(let t, let u): return genericNamespace(key: "LazyMapCollection", t, u)
        case .lazyMapSequence(let base, let element): return genericNamespace(key: "LazyMapSequence", base, element)
        case .lazyPrefixWhileCollection(let t): return genericNamespace(key: "LazyPrefixWhileCollection", t)
        case .lazyPrefixWhileSequence(let base): return genericNamespace(key: "LazyPrefixWhileSequence", base)
        case .lazySequence(let base): return genericNamespace(key: "LazySequence", base)
        case .lazySequenceProtocol: return "LazySequenceProtocol"
        case .losslessStringConvertible: return "LosslessStringConvertible"
        case .mainActor: return "MainActor"
        case .managedBuffer(let header, let element): return genericNamespace(key: "ManagedBuffer", header, element)
        case .managedBufferPointer(let header, let element): return genericNamespace(key: "ManagedBufferPointer", header, element)
        case .memoryLayout(let t): return genericNamespace(key: "MemoryLayout", t)
        case .mirror: return "Mirror"
        case .mirrorPath: return "MirrorPath"
        case .mutableCollection(let element): return genericNamespace(key: "MutableCollection", element)
        case .mutableRawSpan: return "MutableRawSpan"
        case .mutableRef(let value): return genericNamespace(key: "MutableRef", value)
        case .mutableSpan(let element): return genericNamespace(key: "MutableSpan", element)
        case .never: return "Never"
        case .numeric: return "Numeric"
        case .objectIdentifier: return "ObjectIdentifier"
        case .opaquePointer: return "OpaquePointer"
        case .optionSet: return "OptionSet"
        case .optional(let wrapped): return genericNamespace(key: "Optional", wrapped)
        case .outputRawSpan: return "OutputRawSpan"
        case .outputSpan(let element): return genericNamespace(key: "OutputSpan", element)
        case .partialAsyncTask: return "PartialAsyncTask"
        case .partialKeyPath(let root): return genericNamespace(key: "PartialKeyPath", root)
        case .partialRangeFrom(let bound): return genericNamespace(key: "PartialRangeFrom", bound)
        case .partialRangeThrough(let bound): return genericNamespace(key: "PartialRangeThrough", bound)
        case .partialRangeUpTo(let bound): return genericNamespace(key: "PartialRangeUpTo", bound)
        case .playgroundQuickLook: return "PlaygroundQuickLook"
        case .prefixSequence(let base): return genericNamespace(key: "PrefixSequence", base)
        case .randomAccessCollection(let element): return genericNamespace(key: "RandomAccessCollection", element)
        case .randomNumberGenerator(let element): return genericNamespace(key: "RandomNumberGenerator", element)
        case .range(let bound): return genericNamespace(key: "Range", bound)
        case .rangeExpression(let bound): return genericNamespace(key: "RangeExpression", bound)
        case .rangeReplaceableCollection(let element): return genericNamespace(key: "RangeReplaceableCollection", element)
        case .rangeSet(let bound): return genericNamespace(key: "RangeSet", bound)
        case .rawRepresentable(let rawValue): return genericNamespace(key: "RawRepresentable", rawValue)
        case .rawSpan: return "RawSpan"
        case .ref(let value): return genericNamespace(key: "Ref", value)
        case .referenceWritableKeyPath(let root, let value): return genericNamespace(key: "ReferenceWritableKeyPath", root, value)
        case .regex(let output): return genericNamespace(key: "Regex", output)
        case .regexComponent(let regexOutput): return genericNamespace(key: "RegexComponent", regexOutput)
        case .regexRepetitionBehavior: return "RegexRepetitionBehavior"
        case .regexSemanticLevel: return "RegexSemanticLevel"
        case .regexWordBoundaryKind: return "RegexWordBoundaryKind"
        case .repeated(let element): return genericNamespace(key: "Repeated", element)
        case .result(let success, let failure): return genericNamespace(key: "Result", success, failure)
        case .reversedCollection(let base): return genericNamespace(key: "ReversedCollection", base)
        case .simd: return "SIMD"
        case .simd16(let scalar): return genericNamespace(key: "SIMD16", scalar)
        case .simd2(let scalar): return genericNamespace(key: "SIMD2", scalar)
        case .simd32(let scalar): return genericNamespace(key: "SIMD32", scalar)
        case .simd4(let scalar): return genericNamespace(key: "SIMD4", scalar)
        case .simd64(let scalar): return genericNamespace(key: "SIMD64", scalar)
        case .simd8(let scalar): return genericNamespace(key: "SIMD8", scalar)
        case .simdMask(let storage): return genericNamespace(key: "SIMDMask", storage)
        case .simdScalar: return "SIMDScalar"
        case .simdStorage: return "SIMDStorage"
        case .sendable: return "Sendable"
        case .sendableMetatype: return "SendableMetatype"
        case .sequence(let element): return genericNamespace(key: "Sequence", element)
        case .serialExecutor: return "SerialExecutor"
        case .set(let element): return genericNamespace(key: "Set", element)
        case .setAlgebra(let element): return genericNamespace(key: "SetAlgebra", element)
        case .setIndex(let element): return genericNamespace(key: "SetIndex", element)
        case .setIterator(let element): return genericNamespace(key: "SetIterator", element)
        case .signedInteger: return "SignedInteger"
        case .signedNumeric: return "SignedNumeric"
        case .singleValueDecodingContainer: return "SingleValueDecodingContainer"
        case .singleValueEncodingContainer: return "SingleValueEncodingContainer"
        case .slice(let base): return genericNamespace(key: "Slice", base)
        case .span(let element): return genericNamespace(key: "Span", element)
        case .staticBigInt: return "StaticBigInt"
        case .staticString: return "StaticString"
        case .strideThrough(let element): return genericNamespace(key: "StrideThrough", element)
        case .strideThroughIterator(let element): return genericNamespace(key: "StrideThroughIterator", element)
        case .strideTo(let element): return genericNamespace(key: "StrideTo", element)
        case .strideToIterator(let element): return genericNamespace(key: "StrideToIterator", element)
        case .strideable(let stride): return genericNamespace(key: "Strideable", stride)
        case .string: return "String"
        case .stringInterpolationProtocol: return "StringInterpolationProtocol"
        case .stringLiteralType: return "StringLiteralType"
        case .stringProtocol: return "StringProtocol"
        case .substring: return "Substring"
        case .suspendingClock: return "SuspendingClock"
        case .systemRandomNumberGenerator: return "SystemRandomNumberGenerator"
        case .task(let success, let failure): return genericNamespace(key: "Task", success, failure)
        case .taskExecutor: return "TaskExecutor"
        case .taskGroup(let childTaskResult): return genericNamespace(key: "TaskGroup", childTaskResult)
        case .taskLocal(let value): return genericNamespace(key: "TaskLocal", value)
        case .taskPriority: return "TaskPriority"
        case .textOutputStream: return "TextOutputStream"
        case .textOutputStreamable: return "TextOutputStreamable"
        case .throwingDiscardingTaskGroup(let failure): return genericNamespace(key: "ThrowingDiscardingTaskGroup", failure)
        case .throwingTaskGroup(let childTaskResult, let failure): return genericNamespace(key: "ThrowingTaskGroup", childTaskResult, failure)
        case .uint: return "UInt"
        case .uint128: return "UInt128"
        case .uint16: return "UInt16"
        case .uint32: return "UInt32"
        case .uint64: return "UInt64"
        case .uint8: return "UInt8"
        case .utf8Span: return "UTF8Span"
        case .unboundedRange: return "UnboundedRange"
        case .unboundedRange_: return "UnboundedRange_"
        case .unfoldFirstSequence(let t): return genericNamespace(key: "UnfoldFirstSequence", t)
        case .unfoldSequence(let element, let state): return genericNamespace(key: "UnfoldSequence", element, state)
        case .unicode: return "Unicode"
        case .unicodeCodec: return "UnicodeCodec"
        case .unicodeDecodingResult: return "UnicodeDecodingResult"
        case .unicodeScalarType: return "UnicodeScalarType"
        case .uniqueArray(let element): return genericNamespace(key: "UniqueArray", element)
        case .uniqueBox(let value): return genericNamespace(key: "UniqueBox", value)
        case .unkeyedDecodingContainer: return "UnkeyedDecodingContainer"
        case .unkeyedEncodingContainer: return "UnkeyedEncodingContainer"
        case .unmanaged(let instance): return genericNamespace(key: "Unmanaged", instance)
        case .unownedJob: return "UnownedJob"
        case .unownedSerialExecutor: return "UnownedSerialExecutor"
        case .unownedTaskExecutor: return "UnownedTaskExecutor"
        case .unsafeBufferPointer(let element): return genericNamespace(key: "UnsafeBufferPointer", element)
        case .unsafeContinuation(let t, let e): return genericNamespace(key: "UnsafeContinuation", t, e)
        case .unsafeCurrentTask: return "UnsafeCurrentTask"
        case .unsafeMutableBufferPointer(let element): return genericNamespace(key: "UnsafeMutableBufferPointer", element)
        case .unsafeMutablePointer(let pointee): return genericNamespace(key: "UnsafeMutablePointer", pointee)
        case .unsafeMutableRawBufferPointer: return "UnsafeMutableRawBufferPointer"
        case .unsafeMutableRawPointer: return "UnsafeMutableRawPointer"
        case .unsafePointer(let pointee): return genericNamespace(key: "UnsafePointer", pointee)
        case .unsafeRawBufferPointer: return "UnsafeRawBufferPointer"
        case .unsafeRawPointer: return "UnsafeRawPointer"
        case .unsafeThrowingContinuation(let t): return genericNamespace(key: "UnsafeThrowingContinuation", t)
        case .unsignedInteger: return "UnsignedInteger"
        case .void: return "Void"
        case .writableKeyPath(let root, let value): return genericNamespace(key: "WritableKeyPath", root, value)
        case .zip2Sequence(let sequence1, let sequence2): return genericNamespace(key: "Zip2Sequence", sequence1, sequence2)
        case ._SwiftContext: return "_SwiftContext"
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