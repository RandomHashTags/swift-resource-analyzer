
// MARK: parse
extension StandardLibraryLiteralType {
    package static func parse(
        input: String,
        generics: Set<LiteralGenericParameter>
    ) -> LiteralType? {
        guard let key = input.split(separator: "(").first?.split(separator: ".").first else { return nil }
        let trimmed = String(key)
        //print("StandardLibraryLiteralType.parse;input=\(input)")

        if trimmed.last == "?" {
            return .standardLibrary(.optional(parseLiteralType(
                input: String(trimmed[trimmed.startIndex..<trimmed.index(before: trimmed.endIndex)]),
                generics: generics
            )))
        }
        if trimmed == "Swift", input.hasPrefix("Swift.") {
            if let type = parse(
                input: String(input[input.index(trimmed.startIndex, offsetBy: 6)...]),
                generics: generics
            ) {
                return type
            }
            fatalError("unsupported: \(input)")
        }
        if trimmed.hasPrefix("Swift::") {
            if let type = parse(
                input: String(trimmed[trimmed.index(trimmed.startIndex, offsetBy: 7)...]),
                generics: generics
            ) {
                return type
            }
            fatalError("unsupported: \(trimmed)")
        }
        if trimmed.starts(with: "some "), let nestedType = parse(
            input: String(trimmed[trimmed.index(trimmed.startIndex, offsetBy: 5)..<trimmed.endIndex]),
            generics: generics
        ) {
            return .opaque(nestedType)
        }
        if trimmed.starts(with: "any "), let nestedType = parse(
            input: String(trimmed[trimmed.index(trimmed.startIndex, offsetBy: 4)..<trimmed.endIndex]),
            generics: generics
        ) {
            return .existential(nestedType)
        }
        return parseNoGenerics(trimmed) ?? parseWithGenerics(input: trimmed, generics: generics)
    }
}

// MARK: no generics
extension StandardLibraryLiteralType {
    package static func parseNoGenerics(
        _ input: String
    ) -> LiteralType? {
        switch input {
        case "Actor":                                       return .standardLibrary(.actor)
        case "AdditiveArithmetic":                          return .standardLibrary(.additiveArithmetic)
        case "Any":                                         return .standardLibrary(.any)
        case "AnyClass":                                    return .standardLibrary(.anyClass)
        case "AnyCollection":                               return .standardLibrary(.anyCollection)
        case "AnyHashable":                                 return .standardLibrary(.anyHashable)
        case "AnyIndex":                                    return .standardLibrary(.anyIndex)
        case "AnyIterator":                                 return .standardLibrary(.anyIterator)
        case "AnyKeyPath":                                  return .standardLibrary(.anyKeyPath)
        case "AnyObject":                                   return .standardLibrary(.anyObject)
        case "AnyRegexOutput":                              return .standardLibrary(.anyRegexOutput)
        case "AnySequence":                                 return .standardLibrary(.anySequence)
        case "BinaryInteger":                               return .standardLibrary(.binaryInteger)
        case "BitwiseCopyable":                             return .standardLibrary(.bitwiseCopyable)
        case "CaseIterable":                                return .standardLibrary(.caseIterable)
        case "CBool":                                       return .standardLibrary(.cBool)
        case "CChar":                                       return .standardLibrary(.cChar)
        case "CChar8":                                      return .standardLibrary(.cChar8)
        case "CChar16":                                     return .standardLibrary(.cChar16)
        case "CChar32":                                     return .standardLibrary(.cChar32)
        case "CDouble":                                     return .standardLibrary(.cDouble)
        case "CFloat":                                      return .standardLibrary(.cFloat)
        case "CFloat16":                                    return .standardLibrary(.cFloat16)
        case "CInt":                                        return .standardLibrary(.cInt)
        case "CLong":                                       return .standardLibrary(.cLong)
        case "CLongDouble":                                 return .standardLibrary(.cLongDouble)
        case "CLongLong":                                   return .standardLibrary(.cLongLong)
        case "Codable":                                     return .standardLibrary(.codable)
        case "CodingKey":                                   return .standardLibrary(.codingKey)
        case "Comparable":                                  return .standardLibrary(.comparable)
        case "ConvertibleFromBytes":                        return .standardLibrary(.convertibleFromBytes)
        case "ConvertibleToBytes":                          return .standardLibrary(.convertibleToBytes)
        case "Copyable":                                    return .standardLibrary(.copyable)
        case "CShort":                                      return .standardLibrary(.cShort)
        case "CSignedChar":                                 return .standardLibrary(.cSignedChar)
        case "CUnsignedChar":                               return .standardLibrary(.cUnsignedChar)
        case "CUnsignedInt":                                return .standardLibrary(.cUnsignedInt)
        case "CUnsignedLong":                               return .standardLibrary(.cUnsignedLong)
        case "CUnsignedLongLong":                           return .standardLibrary(.cUnsignedLongLong)
        case "CUnsignedShort":                              return .standardLibrary(.cUnsignedShort)
        case "CustomDebugStringConvertible":                return .standardLibrary(.customDebugStringConvertible)
        case "CustomPlaygroundDisplayConvertible":          return .standardLibrary(.customPlaygroundDisplayConvertible)
        case "CustomStringConvertible":                     return .standardLibrary(.customStringConvertible)
        case "CWideChar":                                   return .standardLibrary(.cWideChar)
        case "Decodable":                                   return .standardLibrary(.decodable)
        case "Decoder":                                     return .standardLibrary(.decoder)
        case "DurationProtocol":                            return .standardLibrary(.durationProtocol)
        case "Encodable":                                   return .standardLibrary(.encodable)
        case "Encoder":                                     return .standardLibrary(.encoder)
        case "Escapable":                                   return .standardLibrary(.escapable)
        case "Equatable":                                   return .standardLibrary(.equatable)
        case "ExpressibleByArrayLiteral":                   return .standardLibrary(.expressibleByArrayLiteral)
        case "ExpressibleByBooleanLiteral":                 return .standardLibrary(.expressibleByBooleanLiteral)
        case "ExpressibleByDictionaryLiteral":              return .standardLibrary(.expressibleByDictionaryLiteral)
        case "ExpressibleByExtendedGraphemeClusterLiteral": return .standardLibrary(.expressibleByExtendedGraphemeClusterLiteral)
        case "ExpressibleByFloatLiteral":                   return .standardLibrary(.expressibleByFloatLiteral)
        case "ExpressibleByIntegerLiteral":                 return .standardLibrary(.expressibleByIntegerLiteral)
        case "ExpressibleByNilLiteral":                     return .standardLibrary(.expressibleByNilLiteral)
        case "ExpressibleByStringInterpolation":            return .standardLibrary(.expressibleByStringInterpolation)
        case "ExpressibleByStringLiteral":                  return .standardLibrary(.expressibleByStringLiteral)
        case "ExpressibleByUnicodeScalarLiteral":           return .standardLibrary(.expressibleByUnicodeScalarLiteral)
        case "FixedWidthInteger":                           return .standardLibrary(.fixedWidthInteger)
        case "GlobalActor":                                 return .standardLibrary(.globalActor)
        case "Hashable":                                    return .standardLibrary(.hashable)
        case "Iterable":                                    return .standardLibrary(.iterable)
        case "IteratorProtocol":                            return .standardLibrary(.iteratorProtocol)
        case "KeyedDecodingContainerProtocol":              return .standardLibrary(.keyedDecodingContainerProtocol)
        case "KeyedEncodingContainerProtocol":              return .standardLibrary(.keyedEncodingContainerProtocol)
        case "LazyCollectionProtocol":                      return .standardLibrary(.lazyCollectionProtocol)
        case "LazySequenceProtocol":                        return .standardLibrary(.lazySequenceProtocol)
        case "LosslessStringConvertible":                   return .standardLibrary(.losslessStringConvertible)
        case "MirrorPath":                                  return .standardLibrary(.mirrorPath)
        case "Numeric":                                     return .standardLibrary(.numeric)
        case "OutputRawSpan":                               return .standardLibrary(.outputRawSpan)
        case "PlaygroundQuickLook":                         return .standardLibrary(.playgroundQuickLook)
        case "Sendable":                                    return .standardLibrary(.sendable)
        case "SendableMetatype":                            return .standardLibrary(.sendableMetatype)
        case "Sequence":                                    return .standardLibrary(.sequence)
        case "SerialExecutor":                              return .standardLibrary(.serialExecutor)
        case "SignedInteger":                               return .standardLibrary(.signedInteger)
        case "SignedNumeric":                               return .standardLibrary(.signedNumeric)
        case "SIMD":                                        return .standardLibrary(.simd)
        case "SIMDScalar":                                  return .standardLibrary(.simdScalar)
        case "SingleValueDecodingContainer":                return .standardLibrary(.singleValueDecodingContainer)
        case "SingleValueEncodingContainer":                return .standardLibrary(.singleValueEncodingContainer)
        case "StringInterpolationProtocol":                 return .standardLibrary(.stringInterpolationProtocol)

        case "Bool":                                        return .standardLibrary(.bool)
        case "BooleanLiteralType":                          return .standardLibrary(.booleanLiteralType)
        case "ByteOrder":                                   return .standardLibrary(.byteOrder)
        case "CodingUserInfoKey":                           return .standardLibrary(.codingUserInfoKey)
        case "CommandLine":                                 return .standardLibrary(.commandLine)
        case "ContinuousClock":                             return .standardLibrary(.continuousClock)
        case "DiscardingTaskGroup":                         return .standardLibrary(.discardingTaskGroup)
        case "Duration":                                    return .standardLibrary(.duration)
        case "ExecutorJob", "Job":                          return .standardLibrary(.executorJob)
        case "ExtendedGraphemeClusterType":                 return .standardLibrary(.extendedGraphemeClusterType)
        case "FloatLiteralType":                            return .standardLibrary(.floatLiteralType)
        case "Hasher":                                      return .standardLibrary(.hasher)
        case "IntegerLiteralType":                          return .standardLibrary(.integerLiteralType)
        case "JobPriority":                                 return .standardLibrary(.jobPriority)
        case "MainActor":                                   return .standardLibrary(.mainActor)
        case "Mirror":                                      return .standardLibrary(.mirror)
        case "MutableRawSpan":                              return .standardLibrary(.mutableRawSpan)
        case "ObjectIdentifier":                            return .standardLibrary(.objectIdentifier)
        case "RegexRepetitionBehavior":                     return .standardLibrary(.regexRepetitionBehavior)
        case "RegexSemanticLevel":                          return .standardLibrary(.regexSemanticLevel)
        case "RegexWordBoundaryKind":                       return .standardLibrary(.regexWordBoundaryKind)
        case "SIMDStorage":                                 return .standardLibrary(.simdStorage)
        case "SuspendingClock":                             return .standardLibrary(.suspendingClock)
        case "SystemRandomNumberGenerator":                 return .standardLibrary(.systemRandomNumberGenerator)
        case "UnicodeScalarType":                           return .standardLibrary(.unicodeScalarType)
        case "UnownedJob", "PartialAsyncTask":              return .standardLibrary(.unownedJob)
        case "Void":                                        return .standardLibrary(.void)

        case "Int":                                         return .standardLibrary(.int)
        case "Int8":                                        return .standardLibrary(.int8)
        case "Int16":                                       return .standardLibrary(.int16)
        case "Int32":                                       return .standardLibrary(.int32)
        case "Int64":                                       return .standardLibrary(.int64)
        case "Int128":                                      return .standardLibrary(.int128)
        case "UInt":                                        return .standardLibrary(.uint)
        case "UInt8":                                       return .standardLibrary(.uint8)
        case "UInt16":                                      return .standardLibrary(.uint16)
        case "UInt32":                                      return .standardLibrary(.uint32)
        case "UInt64":                                      return .standardLibrary(.uint64)
        case "UInt128":                                     return .standardLibrary(.uint128)
        case "StaticBigInt":                                return .standardLibrary(.staticBigInt)

        case "Float":                                       return .standardLibrary(.float)
        case "Float16":                                     return .standardLibrary(.float16)
        case "Float32":                                     return .standardLibrary(.float32)
        case "Float64":                                     return .standardLibrary(.float64)
        case "Float80":                                     return .standardLibrary(.float80)
        case "Double":                                      return .standardLibrary(.double)

        case "Character":                                   return .standardLibrary(.character)
        case "String":                                      return .standardLibrary(.string)
        case "StringLiteralType":                           return .standardLibrary(.stringLiteralType)
        case "StringProtocol":                              return .standardLibrary(.stringProtocol)
        case "StaticString":                                return .standardLibrary(.staticString)
        case "Substring":                                   return .standardLibrary(.substring)

        case "Error":                                       return .standardLibrary(.error)
        case "Never":                                       return .standardLibrary(.never)
        default:                                            return nil
        }
    }
}

// MARK: generics
extension StandardLibraryLiteralType {
    package static func parseWithGenerics(
        input: some StringProtocol,
        generics: Set<LiteralGenericParameter>
    ) -> LiteralType? {
        guard let degeneric = input.split(separator: "<").first else { return nil }
        switch degeneric {

        // single generic
        case "AnyBidirectionalCollection",
                "AnyRandomAccessCollection",
                "Array",
                "ArraySlice",
                "AsyncStream",
                "AsyncDropFirstSequence",
                "AsyncDropWhileSequence",
                "AsyncFilterSequence",
                "AsyncPrefixSequence",
                "AsyncPrefixWhileSequence",
                "AsyncThrowingDropWhileSequence",
                "AsyncThrowingFilterSequence",
                "AsyncThrowingPrefixWhileSequence",
                "BidirectionalCollection",
                "BorrowingIteratorAdapter",
                "Collection",
                "CollectionDifference",
                "CollectionOfOne",
                "ContiguousArray",
                "CountableRange",
                "EmptyCollection",
                "FlattenCollection",
                "FlattenSequence",
                "Span",
                "MutableCollection",
                "MutableSpan",
                "OutputSpan",
                "RandomAccessCollection",
                "RangeReplaceableCollection",
                "RawSpan",
                "Ref",
                "ReversedCollection",
                "Set",
                "SetAlgebra",
                "SetIndex",
                "SetIterator",
                "Slice",
                "Strideable",
                "StrideThrough",
                "StrideTo",
                "StrideToIterator",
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
                "MutableRef",
                "Optional",
                "PartialKeyPath",
                "RangeExpression",
                "SIMD2",
                "SIMD4",
                "SIMD8",
                "SIMD16",
                "SIMD32",
                "SIMD64",
                "SIMDMask",
                "TaskGroup",
                "ThrowingDiscardingTaskGroup",
                "UniqueArray",
                "UniqueBox":
            let nestedType = parseLiteralType(
                input: input[input.index(after: input.firstIndex(of: "<")!)..<input.index(before: input.endIndex)],
                generics: generics
            )
            switch degeneric {
            case "AnyBidirectionalCollection":       return .standardLibrary(.anyBidirectionalCollection(nestedType))
            case "AnyRandomAccessCollection":        return .standardLibrary(.anyRandomAccessCollection(nestedType))
            case "Array":                            return .standardLibrary(.array(nestedType))
            case "ArraySlice":                       return .standardLibrary(.arraySlice(nestedType))
            case "AsyncDropFirstSequence":           return .standardLibrary(.asyncDropFirstSequence(nestedType))
            case "AsyncDropWhileSequence":           return .standardLibrary(.asyncDropWhileSequence(nestedType))
            case "AsyncFilterSequence":              return .standardLibrary(.asyncFilterSequence(nestedType))
            case "AsyncPrefixSequence":              return .standardLibrary(.asyncPrefixSequence(nestedType))
            case "AsyncPrefixWhileSequence":         return .standardLibrary(.asyncPrefixWhileSequence(nestedType))
            case "AsyncThrowingDropWhileSequence":   return .standardLibrary(.asyncThrowingDropWhileSequence(nestedType))
            case "AsyncThrowingFilterSequence":      return .standardLibrary(.asyncThrowingFilterSequence(nestedType))
            case "AsyncThrowingPrefixWhileSequence": return .standardLibrary(.asyncThrowingPrefixWhileSequence(nestedType))
            case "BidirectionalCollection":          return .standardLibrary(.bidirectionalCollection(nestedType))
            case "BorrowingIteratorAdapter":         return .standardLibrary(.borrowingIteratorAdapter(nestedType))
            case "Collection":                       return .standardLibrary(.collection(nestedType))
            case "CollectionDifference":             return .standardLibrary(.collectionDifference(nestedType))
            case "CollectionOfOne":                  return .standardLibrary(.collectionOfOne(nestedType))
            case "ContiguousArray":                  return .standardLibrary(.contiguousArray(nestedType))
            case "CountableRange":                   return .standardLibrary(.countableRange(nestedType))
            case "EmptyCollection":                  return .standardLibrary(.emptyCollection(nestedType))
            case "FlattenCollection":                return .standardLibrary(.flattenCollection(nestedType))
            case "FlattenSequence":                  return .standardLibrary(.flattenSequence(nestedType))
            case "JoinedSequence":                   return .standardLibrary(.joinedSequence(nestedType))
            case "KeyedDecodingContainer":           return .standardLibrary(.keyedDecodingContainer(nestedType))
            case "KeyedEncodingContainer":           return .standardLibrary(.keyedEncodingContainer(nestedType))
            case "LazyCollection":                   return .standardLibrary(.lazyCollection(nestedType))
            case "LazyDropWhileCollection":          return .standardLibrary(.lazyDropWhileCollection(nestedType))
            case "LazyDropWhileSequence":            return .standardLibrary(.lazyDropWhileSequence(nestedType))
            case "LazyFilterCollection":             return .standardLibrary(.lazyFilterCollection(nestedType))
            case "LazyFilterSequence":               return .standardLibrary(.lazyFilterSequence(nestedType))
            case "LazyPrefixWhileCollection":        return .standardLibrary(.lazyPrefixWhileCollection(nestedType))
            case "LazyPrefixWhileSequence":          return .standardLibrary(.lazyPrefixWhileSequence(nestedType))
            case "LazySequence":                     return .standardLibrary(.lazySequence(nestedType))
            case "MemoryLayout":                     return .standardLibrary(.memoryLayout(nestedType))
            case "MutableCollection":                return .standardLibrary(.mutableCollection(nestedType))
            case "MutableRef":                       return .standardLibrary(.mutableRef(nestedType))
            case "MutableSpan":                      return .standardLibrary(.mutableSpan(nestedType))
            case "Optional":                         return .standardLibrary(.optional(nestedType))
            case "OutputSpan":                       return .standardLibrary(.outputSpan(nestedType))
            case "PartialKeyPath":                   return .standardLibrary(.partialKeyPath(nestedType))
            case "RandomAccessCollection":           return .standardLibrary(.randomAccessCollection(nestedType))
            case "RangeExpression":                  return .standardLibrary(.rangeExpression(nestedType))
            case "RangeReplaceableCollection":       return .standardLibrary(.rangeReplaceableCollection(nestedType))
            case "RawSpan":                          return .standardLibrary(.rawSpan(nestedType))
            case "Ref":                              return .standardLibrary(.ref(nestedType))
            case "ReversedCollection":               return .standardLibrary(.reversedCollection(nestedType))
            case "Set":                              return .standardLibrary(.set(nestedType))
            case "SetAlgebra":                       return .standardLibrary(.setAlgebra(nestedType))
            case "SetIndex":                         return .standardLibrary(.setIndex(nestedType))
            case "SetIterator":                      return .standardLibrary(.setIterator(nestedType))
            case "Slice":                            return .standardLibrary(.slice(nestedType))
            case "StrideThrough":                    return .standardLibrary(.strideThrough(nestedType))
            case "Strideable":                       return .standardLibrary(.strideable(nestedType))
            case "StrideTo":                         return .standardLibrary(.strideTo(nestedType))
            case "StrideToIterator":                 return .standardLibrary(.strideToIterator(nestedType))
            case "SIMD2":                            return .standardLibrary(.simd2(nestedType))
            case "SIMD4":                            return .standardLibrary(.simd4(nestedType))
            case "SIMD8":                            return .standardLibrary(.simd8(nestedType))
            case "SIMD16":                           return .standardLibrary(.simd16(nestedType))
            case "SIMD32":                           return .standardLibrary(.simd32(nestedType))
            case "SIMD64":                           return .standardLibrary(.simd64(nestedType))
            case "SIMDMask":                         return .standardLibrary(.simdMask(nestedType))
            case "Span":                             return .standardLibrary(.span(nestedType))
            case "TaskGroup":                        return .standardLibrary(.taskGroup(nestedType))
            case "ThrowingDiscardingTaskGroup":      return .standardLibrary(.throwingDiscardingTaskGroup(nestedType))
            case "UniqueArray":                      return .standardLibrary(.uniqueArray(nestedType))
            case "UniqueBox":                        return .standardLibrary(.uniqueBox(nestedType))
            default:                                 fatalError("unsupported: \(degeneric)")
            }
        case "InlineArray":
            break // TODO: fixme
        
        // multiple generics
        case "AsyncSequence",
                "AsyncIteratorProtocol",
                "AsyncCompactMapSequence",
                "AsyncFlatMapSequence",
                "AsyncMapSequence",
                "AsyncThrowingCompactMapSequence",
                "AsyncThrowingFlatMapSequence",
                "AsyncThrowingMapSequence",
                "AsyncThrowingStream",
                "BorrowingIteratorProtocol",
                "CheckedContinuation",
                "Continuation",
                "Dictionary",
                "KeyPath",
                "KeyValuePairs",
                "ManagedBuffer",
                "ReferenceWritableKeyPath",
                "Result",
                "Task",
                "ThrowingTaskGroup",
                "WritableKeyPath",
                "Zip2Sequence":
            let generics = parseGenerics(
                input: input[input.index(after: input.firstIndex(of: "<")!)..<input.index(before: input.endIndex)],
                generics: generics
            )
            switch degeneric {
            case "AsyncSequence":                   return .standardLibrary(.asyncSequence(elementType: generics[0], failureType: generics[1]))
            case "AsyncIteratorProtocol":           return .standardLibrary(.asyncIteratorProtocol(elementType: generics[0], failureType: generics[1]))
            case "AsyncCompactMapSequence":         return .standardLibrary(.asyncCompactMapSequence(baseType: generics[0], elementOfResultType: generics[1]))
            case "AsyncFlatMapSequence":            return .standardLibrary(.asyncFlatMapSequence(baseType: generics[0], segmentOfResultType: generics[1]))
            case "AsyncMapSequence":                return .standardLibrary(.asyncMapSequence(baseType: generics[0], transformedType: generics[1]))
            case "AsyncThrowingCompactMapSequence": return .standardLibrary(.asyncThrowingCompactMapSequence(baseType: generics[0], elementOfResultType: generics[1]))
            case "AsyncThrowingFlatMapSequence":    return .standardLibrary(.asyncThrowingFlatMapSequence(baseType: generics[0], segmentOfResultType: generics[1]))
            case "AsyncThrowingMapSequence":        return .standardLibrary(.asyncThrowingMapSequence(elementType: generics[0], transformedType: generics[1]))
            case "AsyncThrowingStream":             return .standardLibrary(.asyncThrowingStream(elementType: generics[0], failureType: generics[1]))
            case "BorrowingIteratorProtocol":       return .standardLibrary(.borrowingIteratorProtocol(elementType: generics[0], failureType: generics[1]))
            case "CheckedContinuation":             return .standardLibrary(.checkedContinuation(successType: generics[0], errorType: generics[1]))
            case "Continuation":                    return .standardLibrary(.continuation(successType: generics[0], errorType: generics[1]))
            case "Dictionary":                      return .standardLibrary(.dictionary(key: generics[0], value: generics[1]))
            case "KeyPath":                         return .standardLibrary(.keyPath(rootType: generics[0], valueType: generics[1]))
            case "KeyValuePairs":                   return .standardLibrary(.keyValuePairs(keyType: generics[0], valueType: generics[1]))
            case "ManagedBuffer":                   return .standardLibrary(.managedBuffer(headerType: generics[0], elementType: generics[1]))
            case "ReferenceWritableKeyPath":        return .standardLibrary(.referenceWritableKeyPath(rootType: generics[0], valueType: generics[1]))
            case "Result":                          return .standardLibrary(.result(successType: generics[0], errorType: generics[1]))
            case "Task":                            return .standardLibrary(.task(successType: generics[0], failureType: generics[1]))
            case "ThrowingTaskGroup":               return .standardLibrary(.throwingTaskGroup(childTaskResult: generics[0], failureError: generics[1]))
            case "WritableKeyPath":                 return .standardLibrary(.writableKeyPath(rootType: generics[0], valueType: generics[1]))
            case "Zip2Sequence":                    return .standardLibrary(.zip2Sequence(sequence1Type: generics[0], sequence2Type: generics[1]))
            default:                                fatalError("unsupported: \(degeneric)")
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
                        return .standardLibrary(.inlineArray(size: size, elementType))
                    } else {
                        fatalError("unsupported: \(input)")
                    }
                } else {
                    let nestedType = parseLiteralType(
                        input: input[input.index(after: input.startIndex)..<input.index(before: input.endIndex)],
                        generics: generics
                    )
                    return .standardLibrary(.array(nestedType))
                }
            }
        }
        return nil
    }
}