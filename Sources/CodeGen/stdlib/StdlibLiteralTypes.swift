
extension String {
    func toCamelCase() -> String {
        var s = ""
        s.append(first!.lowercased())
        s.append(contentsOf: self[index(after: startIndex)...])
        return s
    }
}

private func get(
    _ namespace: String,
    generics: [StdlibLiteralType.Generic] = [],
    aliasFor: String? = nil,
) -> StdlibLiteralType {
    return .init(
        namespace: namespace,
        generics: generics,
        aliasForNamespace: aliasFor
    )
}

struct StdlibLiteralType: Sendable {
    let namespace:String
    let generics:[Generic]
    let aliasForNamespace:String?

    let camelCaseName:String

    init(
        namespace: String,
        generics: [Generic],
        aliasForNamespace: String?
    ) {
        self.namespace = namespace
        self.generics = generics
        self.aliasForNamespace = aliasForNamespace
        camelCaseName = namespace.hasPrefix("SIMD") ? "simd\(namespace[namespace.index(namespace.startIndex, offsetBy: 4)...])"
            : namespace.hasPrefix("UInt") ? "uint\(namespace[namespace.index(namespace.startIndex, offsetBy: 4)...])"
            : namespace == "UTF8Span" ? "utf8Span"
            : namespace.toCamelCase()
    }
}

extension StdlibLiteralType {
    struct Generic: Sendable, ExpressibleByStringLiteral {
        let namespace:String
        let camelCaseName:String
        let isInteger:Bool

        init(
            namespace: String,
            isInteger: Bool
        ) {
            self.namespace = namespace
            self.isInteger = isInteger
            camelCaseName = namespace.toCamelCase()
        }

        init(stringLiteral value: StringLiteralType) {
            let values = value.split(separator: " ")
            namespace = String(values.last!)
            isInteger = values.first == "let"
            camelCaseName = namespace.toCamelCase()
        }
    }
}

let standardLibraryTypes = [
    get("_SwiftContext"),

    // MARK: A
    get("Actor"),
    get("AdditiveArithmetic"),
    get("Any"),
    get("AnyBidirectionalCollection", generics: ["Element"]),
    get("AnyClass"),
    get("AnyCollection"),
    get("AnyHashable"),
    get("AnyIndex"),
    get("AnyIterator"),
    get("AnyKeyPath"),
    get("AnyObject"),
    get("AnyRandomAccessCollection", generics: ["Element"]),
    get("AnyRegexOutput"),
    get("AnySequence"),
    get("Array", generics: ["Element"]),
    get("ArraySlice", generics: ["Element"]),
    get("AsyncCompactMapSequence", generics: ["Base", "ElementOfResult"]),
    get("AsyncDropFirstSequence", generics: ["Base"]),
    get("AsyncDropWhileSequence", generics: ["Base"]),
    get("AsyncFilterSequence", generics: ["Base"]),
    get("AsyncFlatMapSequence", generics: ["Base", "SegmentOfResult"]),
    get("AsyncIteratorProtocol", generics: ["Element", "Failure"]),
    get("AsyncMapSequence", generics: ["Base", "Transformed"]),
    get("AsyncPrefixSequence", generics: ["Base"]),
    get("AsyncPrefixWhileSequence", generics: ["Base"]),
    get("AsyncSequence", generics: ["Element", "Failure"]),
    get("AsyncStream", generics: ["Element"]),
    get("AsyncThrowingCompactMapSequence", generics: ["Base", "ElementOfResult"]),
    get("AsyncThrowingDropWhileSequence", generics: ["Base"]),
    get("AsyncThrowingFilterSequence", generics: ["Base"]),
    get("AsyncThrowingFlatMapSequence", generics: ["Base", "SegmentOfResult"]),
    get("AsyncThrowingMapSequence", generics: ["Base", "Transformed"]),
    get("AsyncThrowingPrefixWhileSequence", generics: ["Base"]),
    get("AsyncThrowingStream", generics: ["Element", "Failure"]),

    // MARK: B
    get("BidirectionalCollection", generics: ["Element"]),
    get("BinaryFloatingPoint"),
    get("BinaryInteger"),
    get("BitwiseCopyable"),
    get("Bool"),
    get("BooleanLiteralType"),
    get("BorrowingIteratorAdapter", generics: ["Iterator"]),
    get("BorrowingIteratorProtocol", generics: ["Element", "Failure"]),
    get("ByteOrder"),

    // MARK: C
    get("CaseIterable"),
    get("CancellationError"),
    get("CBool"),
    get("CChar"),
    get("CChar8"),
    get("CChar16"),
    get("CChar32"),
    get("CDouble"),
    get("CFloat"),
    get("CFloat16"),
    get("Character"),
    get("CheckedContinuation", generics: ["T", "E"]),
    get("CInt"),
    get("Clock", generics: ["Duration"]),
    get("CLong"),
    get("CLongDouble"),
    get("CLongLong"),
    get("ClosedRange", generics: ["Bound"]),
    get("Codable"),
    get("CodingKey"),
    get("CodingKeyRepresentable"),
    get("CodingUserInfoKey"),
    get("Collection", generics: ["Element"]),
    get("CollectionDifference", generics: ["ChangeElement"]),
    get("CollectionOfOne", generics: ["Element"]),
    get("CommandLine"),
    get("Comparable"),
    get("ContiguousArray", generics: ["Element"]),
    get("ConvertibleFromBytes"),
    get("ConvertibleToBytes"),
    get("Continuation", generics: ["Success", "Failure"]),
    get("ContinuousClock"),
    get("Copyable"),
    get("CountableClosedRange", generics: ["Bound"]),
    get("CountablePartialRangeFrom", generics: ["Bound"]),
    get("CountableRange", generics: ["Bound"]),
    get("CShort"),
    get("CSignedChar"),
    get("CUnsignedChar"),
    get("CUnsignedInt"),
    get("CUnsignedLong"),
    get("CUnsignedLongLong"),
    get("CUnsignedShort"),
    get("CustomConsumingRegexComponent"),
    get("CustomDebugStringConvertible"),
    get("CustomLeafReflectable"),
    get("CustomPlaygroundDisplayConvertible"),
    get("CustomReflectable"),
    get("CustomStringConvertible"),
    get("CVaListPointer"),
    get("CVarArg"),
    get("CWideChar"),

    // MARK: D
    get("Decodable"),
    get("Decoder"),
    get("DecodingError"),
    get("DefaultIndices", generics: ["Elements"]),
    get("DefaultStringInterpolation"),
    get("Dictionary", generics: ["Key", "Value"]),
    get("DictionaryIndex", generics: ["Key", "Value"]),
    get("DictionaryIterator", generics: ["Key", "Value"]),
    get("DictionaryLiteral", generics: ["Key", "Value"], aliasFor: "KeyValuePairs"),
    get("DiscardingTaskGroup"),
    get("DiscontiguousSlice", generics: ["Base"]),
    get("Double"),
    get("DropFirstSequence", generics: ["Base"]),
    get("DropWhileSequence", generics: ["Base"]),
    get("Duration"),
    get("DurationProtocol"),

    // MARK: E
    get("EmptyCollection", generics: ["Element"]),
    get("Encodable"),
    get("Encoder"),
    get("EncodingError"),
    get("EnumeratedIterator", generics: ["T"]),
    get("EnumeratedSequence", generics: ["Base"]),
    get("Equatable"),
    get("Error"),
    get("Escapable"),
    get("Executor"),
    get("ExecutorJob"),
    get("ExpressibleByArrayLiteral"),
    get("ExpressibleByBooleanLiteral"),
    get("ExpressibleByDictionaryLiteral"),
    get("ExpressibleByExtendedGraphemeClusterLiteral"),
    get("ExpressibleByFloatLiteral"),
    get("ExpressibleByIntegerLiteral"),
    get("ExpressibleByNilLiteral"),
    get("ExpressibleByStringInterpolation"),
    get("ExpressibleByStringLiteral"),
    get("ExpressibleByUnicodeScalarLiteral"),
    get("ExtendedGraphemeClusterType"),

    // MARK: F
    get("FixedWidthInteger"),
    get("FlattenCollection", generics: ["T"]),
    get("FlattenSequence", generics: ["Base"]),
    get("Float"),
    get("Float16"),
    get("Float32"),
    get("Float64"),
    get("Float80"),
    get("FloatingPoint"),
    get("FloatingPointClassification"),
    get("FloatingPointRoundingRule"),
    get("FloatingPointSign"),
    get("FloatLiteralType"),
    get("FullyInhabited"),

    // MARK: G
    get("GlobalActor"),

    // MARK: H
    get("Hashable"),
    get("Hasher"),

    // MARK: I
    get("Identifiable", generics: ["ID"]),
    get("IndexingIterator", generics: ["Elements"]),
    get("InlineArray", generics: ["let count", "Element"]),
    get("InstantProtocol", generics: ["Duration"]),
    get("Int"),
    get("Int8"),
    get("Int16"),
    get("Int32"),
    get("Int64"),
    get("Int128"),
    get("IntegerLiteralType"),
    get("Iterable"),
    get("IteratorProtocol", generics: ["Element"]),
    get("IteratorSequence", generics: ["Base"]),

    // MARK: J
    get("Job", aliasFor: "ExecutorJob"),
    get("JobPriority"),
    get("JoinedSequence", generics: ["Base"]),

    // MARK: K
    get("KeyedDecodingContainer", generics: ["K"]),
    get("KeyedEncodingContainer", generics: ["K"]),
    get("KeyedDecodingContainerProtocol"),
    get("KeyedEncodingContainerProtocol"),
    get("KeyPath", generics: ["Root", "Value"]),
    get("KeyValuePairs", generics: ["Key", "Value"]),

    // MARK: L
    get("LazyCollection", generics: ["T"]),
    get("LazyCollectionProtocol"),
    get("LazyDropWhileCollection", generics: ["T"]),
    get("LazyDropWhileSequence", generics: ["Base"]),
    get("LazyFilterCollection", generics: ["T"]),
    get("LazyFilterSequence", generics: ["Base"]),
    get("LazyMapCollection", generics: ["T", "U"]),
    get("LazyMapSequence", generics: ["Base", "Element"]),
    get("LazyPrefixWhileCollection", generics: ["T"]),
    get("LazyPrefixWhileSequence", generics: ["Base"]),
    get("LazySequence", generics: ["Base"]),
    get("LazySequenceProtocol"),
    get("LosslessStringConvertible"),

    // MARK: M
    get("MainActor"),
    get("ManagedBuffer", generics: ["Header", "Element"]),
    get("ManagedBufferPointer", generics: ["Header", "Element"]),
    get("MemoryLayout", generics: ["T"]),
    get("Mirror"),
    get("MirrorPath"),
    get("MutableCollection", generics: ["Element"]),
    get("MutableRawSpan"),
    get("MutableRef", generics: ["Value"]),
    get("MutableSpan", generics: ["Element"]),

    // MARK: N
    get("Never"),
    get("Numeric"),

    // MARK: O
    get("ObjectIdentifier"),
    get("OpaquePointer"),
    get("Optional", generics: ["Wrapped"]),
    get("OptionSet"),
    get("OutputRawSpan"),
    get("OutputSpan", generics: ["Element"]),

    // MARK: P
    get("PartialAsyncTask", aliasFor: "UnownedJob"),
    get("PartialKeyPath", generics: ["Root"]),
    get("PartialRangeFrom", generics: ["Bound"]),
    get("PartialRangeThrough", generics: ["Bound"]),
    get("PartialRangeUpTo", generics: ["Bound"]),
    get("PlaygroundQuickLook"),
    get("PrefixSequence", generics: ["Base"]),

    // MARK: R
    get("RandomAccessCollection", generics: ["Element"]),
    get("RandomNumberGenerator", generics: ["Element"]),
    get("Range", generics: ["Bound"]),
    get("RangeExpression", generics: ["Bound"]),
    get("RangeReplaceableCollection", generics: ["Element"]),
    get("RangeSet", generics: ["Bound"]),
    get("RawRepresentable", generics: ["RawValue"]),
    get("RawSpan"),
    get("Ref", generics: ["Value"]),
    get("ReferenceWritableKeyPath", generics: ["Root", "Value"]),
    get("Regex", generics: ["Output"]),
    get("RegexComponent", generics: ["RegexOutput"]),
    get("RegexRepetitionBehavior"),
    get("RegexSemanticLevel"),
    get("RegexWordBoundaryKind"),
    get("Repeated", generics: ["Element"]),
    get("Result", generics: ["Success", "Failure"]),
    get("ReversedCollection", generics: ["Base"]),

    // MARK: S
    get("Sendable"),
    get("SendableMetatype"),
    get("Sequence", generics: ["Element"]),
    get("SerialExecutor"),
    get("Set", generics: ["Element"]),
    get("SetAlgebra", generics: ["Element"]),
    get("SetIndex", generics: ["Element"]),
    get("SetIterator", generics: ["Element"]),
    get("SignedInteger"),
    get("SignedNumeric"),
    get("SIMD"),
    get("SIMD2", generics: ["Scalar"]),
    get("SIMD4", generics: ["Scalar"]),
    get("SIMD8", generics: ["Scalar"]),
    get("SIMD16", generics: ["Scalar"]),
    get("SIMD32", generics: ["Scalar"]),
    get("SIMD64", generics: ["Scalar"]),
    get("SIMDMask", generics: ["Storage"]),
    get("SIMDScalar"),
    get("SIMDStorage"),
    get("Span", generics: ["Element"]),
    get("SingleValueDecodingContainer"),
    get("SingleValueEncodingContainer"),
    get("Slice", generics: ["Base"]),
    get("Strideable", generics: ["Stride"]),
    get("String"),
    get("StringInterpolationProtocol"),
    get("StringLiteralType"),
    get("StringProtocol"),
    get("StaticBigInt"),
    get("StaticString"),
    get("StrideThrough", generics: ["Element"]),
    get("StrideThroughIterator", generics: ["Element"]),
    get("StrideTo", generics: ["Element"]),
    get("StrideToIterator", generics: ["Element"]),
    get("Substring"),
    get("SuspendingClock"),
    get("SystemRandomNumberGenerator"),

    // MARK: T
    get("Task", generics: ["Success", "Failure"]),
    get("TaskExecutor"),
    get("TaskGroup", generics: ["ChildTaskResult"]),
    get("TaskLocal", generics: ["Value"]),
    get("TaskPriority"),
    get("TextOutputStream"),
    get("TextOutputStreamable"),
    get("ThrowingTaskGroup", generics: ["ChildTaskResult", "Failure"]),
    get("ThrowingDiscardingTaskGroup", generics: ["Failure"]),

    // MARK: U
    get("UInt"),
    get("UInt8"),
    get("UInt16"),
    get("UInt32"),
    get("UInt64"),
    get("UInt128"),
    get("UnboundedRange"),
    get("UnboundedRange_"),
    get("UnfoldSequence", generics: ["Element", "State"]),
    get("UnfoldFirstSequence", generics: ["T"]),
    get("Unicode"),
    get("UnicodeCodec"),
    get("UnicodeDecodingResult"),
    get("UnicodeScalarType"),
    get("UniqueArray", generics: ["Element"]),
    get("UniqueBox", generics: ["Value"]),
    get("UnkeyedDecodingContainer"),
    get("UnkeyedEncodingContainer"),
    get("Unmanaged", generics: ["Instance"]),
    get("UnownedJob"),
    get("UnownedSerialExecutor"),
    get("UnownedTaskExecutor"),
    get("UnsafeBufferPointer", generics: ["Element"]),
    get("UnsafeContinuation", generics: ["T", "E"]),
    get("UnsafeCurrentTask"),
    get("UnsafeMutableBufferPointer", generics: ["Element"]),
    get("UnsafeMutablePointer", generics: ["Pointee"]),
    get("UnsafeMutableRawBufferPointer"),
    get("UnsafeMutableRawPointer"),
    get("UnsafePointer", generics: ["Pointee"]),
    get("UnsafeRawBufferPointer"),
    get("UnsafeRawPointer"),
    get("UnsafeThrowingContinuation", generics: ["T"]),
    //get("UTF8", aliasFor: "Unicode.UTF8"), // TODO: fix
    get("UnsignedInteger"),
    get("UTF8Span"),

    // MARK: V
    get("Void"),

    // MARK: W
    get("WritableKeyPath", generics: ["Root", "Value"]),

    // MARK: Z
    get("Zip2Sequence", generics: ["Sequence1", "Sequence2"]),
].sorted(by: { $0.namespace < $1.namespace })

let standardLibraryTypesSortedByGenerics: (none: [StdlibLiteralType], one: [StdlibLiteralType], multiple: [StdlibLiteralType]) = {
    var none = [StdlibLiteralType]()
    var one = [StdlibLiteralType]()
    var multiple = [StdlibLiteralType]()
    for type in standardLibraryTypes {
        if type.generics.isEmpty {
            none.append(type)
        } else if type.generics.count == 1 {
            one.append(type)
        } else if type.namespace != "InlineArray" {
            multiple.append(type)
        }
    }
    return (
        none,
        one,
        multiple
    )
}()