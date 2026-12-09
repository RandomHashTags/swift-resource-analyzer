// DO NOT MANUALLY EDIT!
//
// GENERATED 2026-12-09 00:56:47 +0000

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
    case array(LiteralType)
    case arraySlice(LiteralType)
    case asyncCompactMapSequence(base: LiteralType, elementOfResult: LiteralType)
    case asyncDropFirstSequence(LiteralType)
    case asyncDropWhileSequence(LiteralType)
    case asyncFilterSequence(LiteralType)
    case asyncFlatMapSequence(base: LiteralType, segmentOfResult: LiteralType)
    case asyncIteratorProtocol(element: LiteralType, failure: LiteralType)
    case asyncMapSequence(base: LiteralType, transformed: LiteralType)
    case asyncPrefixSequence(LiteralType)
    case asyncPrefixWhileSequence(LiteralType)
    case asyncSequence(element: LiteralType, failure: LiteralType)
    case asyncStream(LiteralType)
    case asyncThrowingCompactMapSequence(base: LiteralType, elementOfResult: LiteralType)
    case asyncThrowingDropWhileSequence(LiteralType)
    case asyncThrowingFilterSequence(LiteralType)
    case asyncThrowingFlatMapSequence(base: LiteralType, segmentOfResult: LiteralType)
    case asyncThrowingMapSequence(base: LiteralType, transformed: LiteralType)
    case asyncThrowingPrefixWhileSequence(LiteralType)
    case asyncThrowingStream(element: LiteralType, failure: LiteralType)
    case bidirectionalCollection(LiteralType)
    case binaryFloatingPoint
    case binaryInteger
    case bitwiseCopyable
    case bool
    case booleanLiteralType
    case borrowingIteratorAdapter(LiteralType)
    case borrowingIteratorProtocol(element: LiteralType, failure: LiteralType)
    case byteOrder
    case cBool
    case cChar
    case cChar16
    case cChar32
    case cChar8
    case cDouble
    case cFloat
    case cFloat16
    case cInt
    case cLong
    case cLongDouble
    case cLongLong
    case cShort
    case cSignedChar
    case cUnsignedChar
    case cUnsignedInt
    case cUnsignedLong
    case cUnsignedLongLong
    case cUnsignedShort
    case cVaListPointer
    case cVarArg
    case cWideChar
    case cancellationError
    case caseIterable
    case character
    case checkedContinuation(t: LiteralType, e: LiteralType)
    case clock(LiteralType)
    case closedRange(LiteralType)
    case codable
    case codingKey
    case codingKeyRepresentable
    case codingUserInfoKey
    case collection(LiteralType)
    case collectionDifference(LiteralType)
    case collectionOfOne(LiteralType)
    case commandLine
    case comparable
    case contiguousArray(LiteralType)
    case continuation(success: LiteralType, failure: LiteralType)
    case continuousClock
    case convertibleFromBytes
    case convertibleToBytes
    case copyable
    case countableClosedRange(LiteralType)
    case countablePartialRangeFrom(LiteralType)
    case countableRange(LiteralType)
    case customConsumingRegexComponent
    case customDebugStringConvertible
    case customLeafReflectable
    case customPlaygroundDisplayConvertible
    case customReflectable
    case customStringConvertible
    case decodable
    case decoder
    case decodingError
    case defaultIndices(LiteralType)
    case defaultStringInterpolation
    case dictionary(key: LiteralType, value: LiteralType)
    case dictionaryIndex(key: LiteralType, value: LiteralType)
    case dictionaryIterator(key: LiteralType, value: LiteralType)
    case dictionaryLiteral(key: LiteralType, value: LiteralType)
    case discardingTaskGroup
    case discontiguousSlice(LiteralType)
    case double
    case dropFirstSequence(LiteralType)
    case dropWhileSequence(LiteralType)
    case duration
    case durationProtocol
    case emptyCollection(LiteralType)
    case encodable
    case encoder
    case encodingError
    case enumeratedIterator(LiteralType)
    case enumeratedSequence(LiteralType)
    case equatable
    case error
    case escapable
    case executor
    case executorJob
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
    case extendedGraphemeClusterType
    case fixedWidthInteger
    case flattenCollection(LiteralType)
    case flattenSequence(LiteralType)
    case float
    case float16
    case float32
    case float64
    case float80
    case floatLiteralType
    case floatingPoint
    case floatingPointClassification
    case floatingPointRoundingRule
    case floatingPointSign
    case fullyInhabited
    case globalActor
    case hashable
    case hasher
    case identifiable(LiteralType)
    case indexingIterator(LiteralType)
    case inlineArray(count: Int, element: LiteralType)
    case instantProtocol(LiteralType)
    case int
    case int128
    case int16
    case int32
    case int64
    case int8
    case integerLiteralType
    case iterable
    case iteratorProtocol(LiteralType)
    case iteratorSequence(LiteralType)
    case job
    case jobPriority
    case joinedSequence(LiteralType)
    case keyPath(root: LiteralType, value: LiteralType)
    case keyValuePairs(key: LiteralType, value: LiteralType)
    case keyedDecodingContainer(LiteralType)
    case keyedDecodingContainerProtocol
    case keyedEncodingContainer(LiteralType)
    case keyedEncodingContainerProtocol
    case lazyCollection(LiteralType)
    case lazyCollectionProtocol
    case lazyDropWhileCollection(LiteralType)
    case lazyDropWhileSequence(LiteralType)
    case lazyFilterCollection(LiteralType)
    case lazyFilterSequence(LiteralType)
    case lazyMapCollection(t: LiteralType, u: LiteralType)
    case lazyMapSequence(base: LiteralType, element: LiteralType)
    case lazyPrefixWhileCollection(LiteralType)
    case lazyPrefixWhileSequence(LiteralType)
    case lazySequence(LiteralType)
    case lazySequenceProtocol
    case losslessStringConvertible
    case mainActor
    case managedBuffer(header: LiteralType, element: LiteralType)
    case managedBufferPointer(header: LiteralType, element: LiteralType)
    case memoryLayout(LiteralType)
    case mirror
    case mirrorPath
    case mutableCollection(LiteralType)
    case mutableRawSpan
    case mutableRef(LiteralType)
    case mutableSpan(LiteralType)
    case never
    case numeric
    case objectIdentifier
    case opaquePointer
    case optionSet
    case optional(LiteralType)
    case outputRawSpan
    case outputSpan(LiteralType)
    case partialAsyncTask
    case partialKeyPath(LiteralType)
    case partialRangeFrom(LiteralType)
    case partialRangeThrough(LiteralType)
    case partialRangeUpTo(LiteralType)
    case playgroundQuickLook
    case prefixSequence(LiteralType)
    case randomAccessCollection(LiteralType)
    case randomNumberGenerator(LiteralType)
    case range(LiteralType)
    case rangeExpression(LiteralType)
    case rangeReplaceableCollection(LiteralType)
    case rangeSet(LiteralType)
    case rawRepresentable(LiteralType)
    case rawSpan
    case ref(LiteralType)
    case referenceWritableKeyPath(root: LiteralType, value: LiteralType)
    case regex(LiteralType)
    case regexComponent(LiteralType)
    case regexRepetitionBehavior
    case regexSemanticLevel
    case regexWordBoundaryKind
    case repeated(LiteralType)
    case result(success: LiteralType, failure: LiteralType)
    case reversedCollection(LiteralType)
    case simd
    case simd16(LiteralType)
    case simd2(LiteralType)
    case simd32(LiteralType)
    case simd4(LiteralType)
    case simd64(LiteralType)
    case simd8(LiteralType)
    case simdMask(LiteralType)
    case simdScalar
    case simdStorage
    case sendable
    case sendableMetatype
    case sequence(LiteralType)
    case serialExecutor
    case set(LiteralType)
    case setAlgebra(LiteralType)
    case setIndex(LiteralType)
    case setIterator(LiteralType)
    case signedInteger
    case signedNumeric
    case singleValueDecodingContainer
    case singleValueEncodingContainer
    case slice(LiteralType)
    case span(LiteralType)
    case staticBigInt
    case staticString
    case strideThrough(LiteralType)
    case strideThroughIterator(LiteralType)
    case strideTo(LiteralType)
    case strideToIterator(LiteralType)
    case strideable(LiteralType)
    case string
    case stringInterpolationProtocol
    case stringLiteralType
    case stringProtocol
    case substring
    case suspendingClock
    case systemRandomNumberGenerator
    case task(success: LiteralType, failure: LiteralType)
    case taskExecutor
    case taskGroup(LiteralType)
    case taskLocal(LiteralType)
    case taskPriority
    case textOutputStream
    case textOutputStreamable
    case throwingDiscardingTaskGroup(LiteralType)
    case throwingTaskGroup(childTaskResult: LiteralType, failure: LiteralType)
    case uint
    case uint128
    case uint16
    case uint32
    case uint64
    case uint8
    case utf8Span
    case unboundedRange
    case unboundedRange_
    case unfoldFirstSequence(LiteralType)
    case unfoldSequence(element: LiteralType, state: LiteralType)
    case unicode
    case unicodeCodec
    case unicodeDecodingResult
    case unicodeScalarType
    case uniqueArray(LiteralType)
    case uniqueBox(LiteralType)
    case unkeyedDecodingContainer
    case unkeyedEncodingContainer
    case unmanaged(LiteralType)
    case unownedJob
    case unownedSerialExecutor
    case unownedTaskExecutor
    case unsafeBufferPointer(LiteralType)
    case unsafeContinuation(t: LiteralType, e: LiteralType)
    case unsafeCurrentTask
    case unsafeMutableBufferPointer(LiteralType)
    case unsafeMutablePointer(LiteralType)
    case unsafeMutableRawBufferPointer
    case unsafeMutableRawPointer
    case unsafePointer(LiteralType)
    case unsafeRawBufferPointer
    case unsafeRawPointer
    case unsafeThrowingContinuation(LiteralType)
    case unsignedInteger
    case void
    case writableKeyPath(root: LiteralType, value: LiteralType)
    case zip2Sequence(sequence1: LiteralType, sequence2: LiteralType)
    case _SwiftContext
}