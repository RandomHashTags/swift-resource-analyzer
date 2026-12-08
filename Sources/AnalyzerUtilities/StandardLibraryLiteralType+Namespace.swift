
extension StandardLibraryLiteralType {
    package var namespace: String {
        switch self {
        case .actor:                                       return "Actor"
        case .additiveArithmetic:                          return "AdditiveArithmetic"

        case .any:                                         return "Any"
        case .asyncSequence(let elementType, let failureType):
            return genericNamespace(key: "AsyncSequence", elementType, failureType)
        case .asyncIteratorProtocol(let elementType, let failureType):
            return genericNamespace(key: "AsyncIteratorProtocol", elementType, failureType)
        case .anyBidirectionalCollection(let lt):
            return genericNamespace(key: "AnyBidirectionalCollection", lt)
        case .anyClass:                                    return "AnyClass"
        case .anyCollection:                               return "AnyCollection"
        case .anyHashable:                                 return "AnyHashable"
        case .anyIndex:                                    return "AnyIndex"
        case .anyIterator:                                 return "AnyIterator"
        case .anyKeyPath:                                  return "AnyKeyPath"
        case .anyObject:                                   return "AnyObject"
        case .anyRandomAccessCollection(let lt):
            return genericNamespace(key: "AnyRandomAccessCollection", lt)
        case .anyRegexOutput:                              return "AnyRegexOutput"
        case .anySequence:                                 return "AnySequence"
        case .binaryFloatingPoint:                         return "BinaryFloatingPoint"
        case .binaryInteger:                               return "BinaryInteger"
        case .bitwiseCopyable:                             return "BitwiseCopyable"
        case .borrowingIteratorProtocol(let elementType, let failureType):
            return genericNamespace(key: "BorrowingIteratorProtocol", elementType, failureType)
        case .caseIterable:                                return "CaseIterable"
        case .codable:                                     return "Codable"
        case .codingKey:                                   return "CodingKey"
        case .collection(let lt):
            return genericNamespace(key: "Collection", lt)
        case .comparable:                                  return "Comparable"
        case .convertibleFromBytes:                        return "ConvertibleFromBytes"
        case .convertibleToBytes:                          return "ConvertibleToBytes"
        case .copyable:                                    return "Copyable"
        case .customDebugStringConvertible:                return "CustomDebugStringConvertible"
        case .customPlaygroundDisplayConvertible:          return "CustomPlaygroundDisplayConvertible"
        case .customStringConvertible:                     return "CustomStringConvertible"
        case .decodable:                                   return "Decodable"
        case .decoder:                                     return "Decoder"
        case .durationProtocol:                            return "DurationProtocol"
        case .encodable:                                   return "Encodable"
        case .encoder:                                     return "Encoder"
        case .equatable:                                   return "Equatable"
        case .escapable:                                   return "Escapable"
        case .expressibleByArrayLiteral:                   return "ExpressibleByArrayLiteral"
        case .expressibleByBooleanLiteral:                 return "ExpressibleByBooleanLiteral"
        case .expressibleByDictionaryLiteral:              return "ExpressibleByDictionaryLiteral"
        case .expressibleByExtendedGraphemeClusterLiteral: return "ExpressibleByExtendedGraphemeClusterLiteral"
        case .expressibleByFloatLiteral:                   return "ExpressibleByFloatLiteral"
        case .expressibleByIntegerLiteral:                 return "ExpressibleByIntegerLiteral"
        case .expressibleByNilLiteral:                     return "ExpressibleByNilLiteral"
        case .expressibleByStringInterpolation:            return "ExpressibleByStringInterpolation"
        case .expressibleByStringLiteral:                  return "ExpressibleByStringLiteral"
        case .expressibleByUnicodeScalarLiteral:           return "ExpressibleByUnicodeScalarLiteral"
        case .fixedWidthInteger:                           return "FixedWidthInteger"
        case .globalActor:                                 return "GlobalActor"
        case .hashable:                                    return "Hashable"
        case .iterable:                                    return "Iterable"
        case .iteratorProtocol:                            return "IteratorProtocol"
        case .keyedDecodingContainerProtocol:              return "KeyedDecodingContainerProtocol"
        case .keyedEncodingContainerProtocol:              return "KeyedEncodingContainerProtocol"
        case .lazyCollectionProtocol:                      return "LazyCollectionProtocol"
        case .lazySequenceProtocol:                        return "LazySequenceProtocol"
        case .losslessStringConvertible:                   return "LosslessStringConvertible"
        case .mirrorPath:                                  return "MirrorPath"
        case .mutableCollection(let lt):
            return genericNamespace(key: "MutableCollection", lt)
        case .numeric:                                     return "Numeric"
        case .outputRawSpan:                               return "OutputRawSpan"
        case .playgroundQuickLook:                         return "PlaygroundQuickLook"
        case .rangeExpression(let lt):
            return genericNamespace(key: "RangeExpression", lt)
        case .rangeReplaceableCollection(let lt):
            return genericNamespace(key: "RangeReplaceableCollection", lt)
        case .randomAccessCollection(let lt):
            return genericNamespace(key: "RandomAccessCollection", lt)
        case .sendable:                                    return "Sendable"
        case .sendableMetatype:                            return "SendableMetatype"
        case .sequence:                                    return "Sequence"
        case .serialExecutor:                              return "SerialExecutor"
        case .setAlgebra(let lt):
            return genericNamespace(key: "SetAlgebra", lt)
        case .signedInteger:                               return "SignedInteger"
        case .signedNumeric:                               return "SignedNumeric"
        case .simd:                                        return "SIMD"
        case .simdScalar:                                  return "SIMDScalar"
        case .singleValueDecodingContainer:                return "SingleValueDecodingContainer"
        case .singleValueEncodingContainer:                return "SingleValueEncodingContainer"
        case .stringInterpolationProtocol:                 return "StringInterpolationProtocol"

        case .asyncStream(let lt):
            return genericNamespace(key: "AsyncStream", lt)
        case .asyncCompactMapSequence(let baseType, let elementOfResultType):
            return genericNamespace(key: "AsyncCompactMapSequence", baseType, elementOfResultType)
        case .asyncDropFirstSequence(let lt):
            return genericNamespace(key: "AsyncDropFirstSequence", lt)
        case .asyncDropWhileSequence(let lt):
            return genericNamespace(key: "AsyncDropWhileSequence", lt)
        case .asyncFilterSequence(let lt):
            return genericNamespace(key: "AsyncFilterSequence", lt)
        case .asyncFlatMapSequence(let baseType, let segmentOfResultType):
            return genericNamespace(key: "AsyncFlatMapSequence", baseType, segmentOfResultType)
        case .asyncMapSequence(let baseType, let transformedType):
            return genericNamespace(key: "AsyncMapSequence", baseType, transformedType)
        case .asyncPrefixSequence(let lt):
            return genericNamespace(key: "AsyncPrefixSequence", lt)
        case .asyncPrefixWhileSequence(let lt):
            return genericNamespace(key: "AsyncPrefixWhileSequence", lt)
        case .asyncThrowingCompactMapSequence(let baseType, let elementOfResultType):
            return genericNamespace(key: "AsyncThrowingCompactMapSequence", baseType, elementOfResultType)
        case .asyncThrowingDropWhileSequence(let lt):
            return genericNamespace(key: "AsyncThrowingDropWhileSequence", lt)
        case .asyncThrowingFilterSequence(let lt):  
            return genericNamespace(key: "AsyncThrowingFilterSequence", lt)
        case .asyncThrowingFlatMapSequence(let baseType, let segmentOfResultType):
            return genericNamespace(key: "AsyncThrowingFlatMapSequence", baseType, segmentOfResultType)
        case .asyncThrowingMapSequence(let elementType, let transformedType):
            return genericNamespace(key: "AsyncThrowingMapSequence", elementType, transformedType)
        case .asyncThrowingPrefixWhileSequence(let lt):
            return genericNamespace(key: "AsyncThrowingPrefixWhileSequence", lt)
        case .asyncThrowingStream(let elementType, let failureType):
            return genericNamespace(key: "AsyncThrowingStream", elementType, failureType)
        case .bidirectionalCollection(let lt):
            return genericNamespace(key: "BidirectionalCollection", lt)
        case .bool:                           return "Bool"
        case .booleanLiteralType:             return "BooleanLiteralType"
        case .borrowingIteratorAdapter(let lt):
            return genericNamespace(key: "BorrowingIteratorAdapter", lt)
        case .byteOrder:                      return "ByteOrder"
        case .cBool:                          return "CBool"
        case .cChar:                          return "CChar"
        case .cChar8:                         return "CChar8"
        case .cChar16:                        return "CChar16"
        case .cChar32:                        return "CChar32"
        case .cDouble:                        return "CDouble"
        case .cFloat:                         return "CFloat"
        case .cFloat16:                       return "CFloat16"
        case .cInt:                           return "CInt"
        case .cLong:                          return "CLong"
        case .cLongDouble:                    return "CLongDouble"
        case .cLongLong:                      return "CLongLong"
        case .codingUserInfoKey:              return "CodingUserInfoKey"
        case .commandLine:                    return "CommandLine"
        case .continuousClock:                return "ContinuousClock"
        case .countableRange(let lt):
            return genericNamespace(key: "CountableRange", lt)
        case .cShort:                         return "CShort"
        case .cSignedChar:                    return "CSignedChar"
        case .cUnsignedChar:                  return "CUnsignedChar"
        case .cUnsignedInt:                   return "CUnsignedInt"
        case .cUnsignedLong:                  return "CUnsignedLong"
        case .cUnsignedLongLong:              return "CUnsignedLongLong"
        case .cUnsignedShort:                 return "CUnsignedShort"
        case .cWideChar:                      return "CWideChar"
        case .discardingTaskGroup:            return "DiscardingTaskGroup"
        case .duration:                       return "Duration"
        case .emptyCollection(let lt):
            return genericNamespace(key: "EmptyCollection", lt)
        case .executorJob, .job:              return "ExecutorJob"
        case .extendedGraphemeClusterType:    return "ExtendedGraphemeClusterType"
        case .flattenCollection(let lt):
            return genericNamespace(key: "FlattenCollection", lt)
        case .flattenSequence(let lt):
            return genericNamespace(key: "FlattenSequence", lt)
        case .floatLiteralType:               return "FloatLiteralType"
        case .hasher:                         return "Hasher"
        case .integerLiteralType:             return "IntegerLiteralType"
        case .jobPriority:                    return "JobPriority"
        case .joinedSequence(let lt):
            return genericNamespace(key: "JoinedSequence", lt)
        case .keyedDecodingContainer(let lt):
            return genericNamespace(key: "KeyedDecodingContainer", lt)
        case .keyedEncodingContainer(let lt):
            return genericNamespace(key: "KeyedEncodingContainer", lt)
        case .mainActor:                      return "MainActor"
        case .managedBuffer(let headerType, let elementType):
            return genericNamespace(key: "ManagedBuffer", headerType, elementType)
        case .memoryLayout(let lt):
            return genericNamespace(key: "MemoryLayout", lt)
        case .mirror:                         return "Mirror"
        case .mutableRawSpan:                 return "MutableRawSpan"
        case .objectIdentifier:               return "ObjectIdentifier"
        case .regexRepetitionBehavior:        return "RegexRepetitionBehavior"
        case .regexSemanticLevel:             return "RegexSemanticLevel"
        case .regexWordBoundaryKind:          return "RegexWordBoundaryKind"
        case .reversedCollection(let lt):
            return genericNamespace(key: "ReversedCollection", lt)
        case .setIndex(let lt):
            return genericNamespace(key: "SetIndex", lt)
        case .setIterator(let lt):
            return genericNamespace(key: "SetIterator", lt)
        case .slice(let lt):
            return genericNamespace(key: "Slice", lt)
        case .simdStorage:                    return "SIMDStorage"
        case .strideable(let lt):
            return genericNamespace(key: "Strideable", lt)
        case .strideThrough(let lt):
            return genericNamespace(key: "StrideThrough", lt)
        case .strideTo(let lt):
            return genericNamespace(key: "StrideTo", lt)
        case .strideToIterator(let lt):
            return genericNamespace(key: "StrideToIterator", lt)
        case .suspendingClock:                return "SuspendingClock"
        case .systemRandomNumberGenerator:    return "SystemRandomNumberGenerator"
        case .unicodeScalarType:              return "UnicodeScalarType"
        case .uniqueBox(let lt):
            return genericNamespace(key: "UniqueBox", lt)
        case .unownedJob, .partialAsyncTask:  return "UnknownJob"
        case .void:                           return "Void"
        case .zip2Sequence(let sequence1Type, let sequence2Type):
            return genericNamespace(key: "Zip2Sequence", sequence1Type, sequence2Type)

        case .int:                            return "Int"
        case .int8:                           return "Int8"
        case .int16:                          return "Int16"
        case .int32:                          return "Int32"
        case .int64:                          return "Int64"
        case .int128:                         return "Int128"
        case .uint:                           return "UInt"
        case .uint8:                          return "UInt8"
        case .uint16:                         return "UInt16"
        case .uint32:                         return "UInt32"
        case .uint64:                         return "UInt64"
        case .uint128:                        return "UInt128"
        case .staticBigInt:                   return "StaticBigInt"

        case .float:                          return "Float"
        case .float16:                        return "Float16"
        case .float32:                        return "Float32"
        case .float64:                        return "Float64"
        case .float80:                        return "Float80"
        case .double:                         return "Double"

        case .character:                      return "Character"
        case .string:                         return "String"
        case .stringLiteralType:              return "StringLiteralType"
        case .stringProtocol:                 return "StringProtocol"
        case .staticString:                   return "StaticString"
        case .substring:                      return "Substring"

        case .error:                          return "Error"
        case .never:                          return "Never"

        case .collectionDifference(let lt):
            return genericNamespace(key: "CollectionDifference", lt)
        case .collectionOfOne(let lt):
            return genericNamespace(key: "CollectionOfOne", lt)
        case .lazyCollection(let lt):
            return genericNamespace(key: "LazyCollection", lt)
        case .lazyDropWhileCollection(let lt):
            return genericNamespace(key: "LazyDropWhileCollection", lt)
        case .lazyDropWhileSequence(let lt):
            return genericNamespace(key: "LazyDropWhileSequence", lt)
        case .lazyFilterCollection(let lt):
            return genericNamespace(key: "LazyFilterCollection", lt)
        case .lazyFilterSequence(let lt):
            return genericNamespace(key: "LazyFilterSequence", lt)
        case .lazyPrefixWhileCollection(let lt):
            return genericNamespace(key: "LazyPrefixWhileCollection", lt)
        case .lazyPrefixWhileSequence(let lt):
            return genericNamespace(key: "LazyPrefixWhileSequence", lt)
        case .lazySequence(let lt):
            return genericNamespace(key: "LazySequence", lt)
        case .partialKeyPath(let lt):
            return genericNamespace(key: "PartialKeyPath", lt)

        case .optional(let lt):
            return genericNamespace(key: "Optional", lt)


        case .ref(let lt):
            return genericNamespace(key: "Ref", lt)
        case .mutableRef(let lt):
            return genericNamespace(key: "MutableRef", lt)

        case .simd2(let lt):
            return genericNamespace(key: "SIMD2", lt)
        case .simd4(let lt):
            return genericNamespace(key: "SIMD4", lt)
        case .simd8(let lt):
            return genericNamespace(key: "SIMD8", lt)
        case .simd16(let lt):
            return genericNamespace(key: "SIMD16", lt)
        case .simd32(let lt):
            return genericNamespace(key: "SIMD32", lt)
        case .simd64(let lt):
            return genericNamespace(key: "SIMD64", lt)
        case .simdMask(let lt):
            return genericNamespace(key: "SIMDMask", lt)

        case .array(let lt):
            return genericNamespace(key: "Array", lt)
        case .arraySlice(let lt):
            return genericNamespace(key: "ArraySlice", lt)
        case .contiguousArray(let lt):
            return genericNamespace(key: "ContiguousArray", lt)
        case .inlineArray(let size, let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "InlineArray<\(size), \(ns)>"
        case .uniqueArray(let lt):
            return genericNamespace(key: "UniqueArray", lt)

        case .range(let lt):
            return genericNamespace(key: "Range", lt)
        case .closedRange(let lt):
            return genericNamespace(key: "ClosedRange", lt)

        case .span(let lt):
            return genericNamespace(key: "Span", lt)
        case .mutableSpan(let lt):
            return genericNamespace(key: "MutableSpan", lt)
        case .outputSpan(let lt):
            return genericNamespace(key: "OutputSpan", lt)
        case .rawSpan(let lt):
            return genericNamespace(key: "RawSpan", lt)

        case .set(let lt):
            return genericNamespace(key: "Set", lt)

        case .dictionary(let key, let value):
            return genericNamespace(key: "Dictionary", key, value)

        case .checkedContinuation(let successType, let errorType):
            return genericNamespace(key: "CheckedContinuation", successType, errorType)
        case .continuation(let successType, let errorType):
            return genericNamespace(key: "Continuation", successType, errorType)
        case .keyPath(let rootType, let valueType):
            return genericNamespace(key: "KeyPath", rootType, valueType)
        case .keyValuePairs(let keyType, let valueType):
            return genericNamespace(key: "KeyValuePairs", keyType, valueType)
        case .referenceWritableKeyPath(let rootType, let valueType):
            return genericNamespace(key: "ReferenceWritableKeyPath", rootType, valueType)
        case .result(let successType, let errorType):
            return genericNamespace(key: "Result", successType, errorType)
        case .task(let successType, let failureType):
            return genericNamespace(key: "Task", successType, failureType)
        case .taskGroup(let lt):
            return genericNamespace(key: "TaskGroup", lt)
        case .throwingTaskGroup(let childTaskResult, let failureError):
            return genericNamespace(key: "ThrowingTaskGroup", childTaskResult, failureError)
        case .throwingDiscardingTaskGroup(let lt):
            return genericNamespace(key: "ThrowingDiscardingTaskGroup", lt)
        case .writableKeyPath(let rootType, let valueType):
            return genericNamespace(key: "WritableKeyPath", rootType, valueType)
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