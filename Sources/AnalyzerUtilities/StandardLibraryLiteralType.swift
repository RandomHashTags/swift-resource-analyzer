
package indirect enum StandardLibraryLiteralType: Sendable, Hashable {
    case actor
    case additiveArithmetic

    case any

    case anyBidirectionalCollection(LiteralType)
    case anyClass
    case anyCollection
    case anyHashable
    case anyIndex
    case anyIterator
    case anyKeyPath
    case anyObject
    case anyRandomAccessCollection(LiteralType)
    case anyRegexOutput
    case anySequence
    case asyncSequence(elementType: LiteralType, failureType: LiteralType)
    case asyncIteratorProtocol(elementType: LiteralType, failureType: LiteralType)
    case bidirectionalCollection(LiteralType)
    case binaryFloatingPoint
    case binaryInteger
    case bitwiseCopyable
    case borrowingIteratorProtocol(elementType: LiteralType, failureType: LiteralType)
    case caseIterable
    case collection(LiteralType)
    case comparable
    case convertibleFromBytes
    case convertibleToBytes
    case codable
    case codingKey
    case copyable
    case customDebugStringConvertible
    case customPlaygroundDisplayConvertible
    case customStringConvertible
    case decodable
    case decoder
    case durationProtocol
    case encodable
    case encoder
    case equatable
    case escapable
    case expressibleByArrayLiteral
    case expressibleByBooleanLiteral
    case expressibleByDictionaryLiteral
    case expressibleByExtendedGraphemeClusterLiteral
    case expressibleByFloatLiteral
    case expressibleByIntegerLiteral
    case expressibleByNilLiteral
    case expressibleByStringInterpolation
    case expressibleByStringLiteral
    case expressibleByUnicodeScalarLiteral
    case fixedWidthInteger
    case globalActor
    case hashable
    case iterable
    case iteratorProtocol
    case keyedDecodingContainerProtocol
    case keyedEncodingContainerProtocol
    case lazyCollectionProtocol
    case lazySequenceProtocol
    case losslessStringConvertible
    case mirrorPath
    case mutableCollection(LiteralType)
    case numeric
    case playgroundQuickLook
    case randomAccessCollection(LiteralType)
    case rangeExpression(LiteralType)
    case rangeReplaceableCollection(LiteralType)
    case sendable
    case sendableMetatype
    case sequence
    case serialExecutor
    case setAlgebra(LiteralType)
    case signedInteger
    case signedNumeric
    case simdScalar
    case singleValueDecodingContainer
    case singleValueEncodingContainer
    case strideable(LiteralType)
    case stringInterpolationProtocol

    case asyncStream(LiteralType)
    case asyncCompactMapSequence(baseType: LiteralType, elementOfResultType: LiteralType)
    case asyncDropFirstSequence(LiteralType)
    case asyncDropWhileSequence(LiteralType)
    case asyncFilterSequence(LiteralType)
    case asyncFlatMapSequence(baseType: LiteralType, segmentOfResultType: LiteralType)
    case asyncMapSequence(baseType: LiteralType, transformedType: LiteralType)
    case asyncPrefixSequence(LiteralType)
    case asyncPrefixWhileSequence(LiteralType)
    case asyncThrowingCompactMapSequence(baseType: LiteralType, elementOfResultType: LiteralType)
    case asyncThrowingDropWhileSequence(LiteralType)
    case asyncThrowingFilterSequence(LiteralType)
    case asyncThrowingFlatMapSequence(baseType: LiteralType, segmentOfResultType: LiteralType)
    case asyncThrowingMapSequence(elementType: LiteralType, transformedType: LiteralType)
    case asyncThrowingPrefixWhileSequence(LiteralType)
    case asyncThrowingStream(elementType: LiteralType, failureType: LiteralType)
    case bool
    case booleanLiteralType
    case borrowingIteratorAdapter(LiteralType)
    case byteOrder
    case cBool
    case cChar
    case cChar8
    case cChar16
    case cChar32
    case cDouble
    case cFloat
    case cFloat16
    case cInt
    case cLong
    case cLongDouble
    case cLongLong
    case codingUserInfoKey
    case collectionDifference(LiteralType)
    case collectionOfOne(LiteralType)
    case commandLine
    case continuousClock
    case countableRange(LiteralType)
    case cShort
    case cSignedChar
    case cUnsignedChar
    case cUnsignedInt
    case cUnsignedLong
    case cUnsignedLongLong
    case cUnsignedShort
    case cWideChar
    case discardingTaskGroup
    case duration
    case emptyCollection(LiteralType)
    case executorJob, job
    case extendedGraphemeClusterType
    case flattenCollection(LiteralType)
    case flattenSequence(LiteralType)
    case floatLiteralType
    case hasher
    case integerLiteralType
    case jobPriority
    case keyedDecodingContainer(LiteralType)
    case keyedEncodingContainer(LiteralType)
    case lazyCollection(LiteralType)
    case lazyDropWhileCollection(LiteralType)
    case lazyDropWhileSequence(LiteralType)
    case lazyFilterCollection(LiteralType)
    case lazyFilterSequence(LiteralType)
    case lazyPrefixWhileCollection(LiteralType)
    case lazyPrefixWhileSequence(LiteralType)
    case lazySequence(LiteralType)
    case mainActor
    case managedBuffer(headerType: LiteralType, elementType: LiteralType)
    case memoryLayout(LiteralType)
    case mirror
    case joinedSequence(LiteralType)
    case objectIdentifier
    case partialKeyPath(LiteralType)
    case regexRepetitionBehavior
    case regexSemanticLevel
    case regexWordBoundaryKind
    case reversedCollection(LiteralType)
    case setIndex(LiteralType)
    case setIterator(LiteralType)
    case simd
    case simdStorage
    case slice(LiteralType)
    case strideThrough(LiteralType)
    case strideTo(LiteralType)
    case strideToIterator(LiteralType)
    case suspendingClock
    case systemRandomNumberGenerator
    case unicodeScalarType
    case uniqueBox(LiteralType)
    case unownedJob, partialAsyncTask
    case void
    case zip2Sequence(sequence1Type: LiteralType, sequence2Type: LiteralType)

    case int
    case int8
    case int16
    case int32
    case int64
    case int128
    case uint
    case uint8
    case uint16
    case uint32
    case uint64
    case uint128
    case staticBigInt

    case float
    case float16
    case float32
    case float64
    case float80
    case double

    case character
    case string
    case stringLiteralType
    case stringProtocol
    case staticString
    case substring

    case error
    case never

    case optional(LiteralType)

    case ref(LiteralType)
    case mutableRawSpan
    case mutableRef(LiteralType)
    case outputRawSpan

    case simd2(LiteralType)
    case simd4(LiteralType)
    case simd8(LiteralType)
    case simd16(LiteralType)
    case simd32(LiteralType)
    case simd64(LiteralType)
    case simdMask(LiteralType)

    case array(LiteralType)
    case arraySlice(LiteralType)
    case contiguousArray(LiteralType)
    case inlineArray(size: Int, LiteralType)
    case uniqueArray(LiteralType)

    case range(LiteralType)
    case closedRange(LiteralType)

    case span(LiteralType)
    case mutableSpan(LiteralType)
    case outputSpan(LiteralType)
    case rawSpan(LiteralType)

    case set(LiteralType)

    case dictionary(key: LiteralType, value: LiteralType)

    case checkedContinuation(successType: LiteralType, errorType: LiteralType)
    case continuation(successType: LiteralType, errorType: LiteralType)
    case keyPath(rootType: LiteralType, valueType: LiteralType)
    case keyValuePairs(keyType: LiteralType, valueType: LiteralType)
    case referenceWritableKeyPath(rootType: LiteralType, valueType: LiteralType)
    case result(successType: LiteralType, errorType: LiteralType)
    case task(successType: LiteralType, failureType: LiteralType)
    case taskGroup(LiteralType)
    case throwingTaskGroup(childTaskResult: LiteralType, failureError: LiteralType)
    case throwingDiscardingTaskGroup(_ failureError: LiteralType)
    case writableKeyPath(rootType: LiteralType, valueType: LiteralType)
}

// MARK: isIterable
extension StandardLibraryLiteralType {
    /// Whether or not the type is iterable (conforms to `Iterable` or `Iterator`).
    package var isIterable: Bool {
        return isArray || isSet || isSpan
    }
}

// MARK: isArray
extension StandardLibraryLiteralType {
    package var isArray: Bool {
        switch self {
        case .array,
                .arraySlice,
                .contiguousArray,
                .inlineArray,
                .uniqueArray:
            return true
        default:
            return false
        }
    }
}

// MARK: isSet
extension StandardLibraryLiteralType {
    package var isSet: Bool {
        switch self {
        case .set:
            return true
        default:
            return false
        }
    }
}

// MARK: isRange
extension StandardLibraryLiteralType {
    package var isRange: Bool {
        switch self {
        case .range, .closedRange:
            return true
        default:
            return false
        }
    }
}

// MARK: isSpan
extension StandardLibraryLiteralType {
    package var isSpan: Bool {
        switch self {
        case .span,
                .mutableRawSpan,
                .mutableSpan,
                .outputRawSpan,
                .outputSpan,
                .rawSpan:
            return true
        default:
            return false
        }
    }
}