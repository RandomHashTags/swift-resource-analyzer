
extension StandardLibraryLiteralType {
    package var namespace: String {
        switch self {
        case .actor:                        return "Actor"
        case .additiveArithmetic:           return "AdditiveArithmetic"

        case .any:                          return "Any"

        case .anyCollection:                return "AnyCollection"
        case .anyHashable:                  return "AnyHashable"
        case .anyIndex:                     return "AnyIndex"
        case .anyIterator:                  return "AnyIterator"
        case .anyKeyPath:                   return "AnyKeyPath"
        case .anyRandomAccessCollection:    return "AnyRandomAccessCollection"
        case .anySequence:                  return "AnySequence"
        case .binaryFloatingPoint:          return "BinaryFloatingPoint"
        case .binaryInteger:                return "BinaryInteger"
        case .bitwiseCopyable:              return "BitwiseCopyable"
        case .caseIterable:                 return "CaseIterable"
        case .collection:                   return "Collection"
        case .comparable:                   return "Comparable"
        case .codable:                      return "Codable"
        case .codingKey:                    return "CodingKey"
        case .copyable:                     return "Copyable"
        case .customStringConvertible:      return "CustomStringConvertible"
        case .decodable:                    return "Decodable"
        case .decoder:                      return "Decoder"
        case .durationProtocol:             return "DurationProtocol"
        case .encodable:                    return "Encodable"
        case .encoder:                      return "Encoder"
        case .equatable:                    return "Equatable"
        case .escapable:                    return "Escapable"
        case .fixedWidthInteger:            return "FixedWidthInteger"
        case .globalActor:                  return "GlobalActor"
        case .hashable:                     return "Hashable"
        case .iterable:                     return "Iterable"
        case .iteratorProtocol:             return "IteratorProtocol"
        case .lazyCollectionProtocol:       return "LazyCollectionProtocol"
        case .lazySequenceProtocol:         return "LazySequenceProtocol"
        case .numeric:                      return "Numeric"
        case .randomAccessCollection:       return "RandomAccessCollection"
        case .sendable:                     return "Sendable"
        case .sequence:                     return "Sequence"
        case .signedNumeric:                return "SignedNumeric"

        case .bool:                        return "Bool"
        case .byteOrder:                   return "ByteOrder"
        case .codingUserInfoKey:           return "CodingUserInfoKey"
        case .commandLine:                 return "CommandLine"
        case .continuousClock:             return "ContinuousClock"
        case .discardingTaskGroup:         return "DiscardingTaskGroup"
        case .duration:                    return "Duration"
        case .hasher:                      return "Hasher"
        case .objectIdentifier:            return "ObjectIdentifier"
        case .regexRepetitionBehavior:     return "RegexRepetitionBehavior"
        case .regexSemanticLevel:          return "RegexSemanticLevel"
        case .regexWordBoundaryKind:       return "RegexWordBoundaryKind"
        case .suspendingClock:             return "SuspendingClock"
        case .systemRandomNumberGenerator: return "SystemRandomNumberGenerator"
        case .void:                        return "Void"

        case .int:                         return "Int"
        case .int8:                        return "Int8"
        case .int16:                       return "Int16"
        case .int32:                       return "Int32"
        case .int64:                       return "Int64"
        case .int128:                      return "Int128"
        case .uint:                        return "UInt"
        case .uint8:                       return "UInt8"
        case .uint16:                      return "UInt16"
        case .uint32:                      return "UInt32"
        case .uint64:                      return "UInt64"
        case .uint128:                     return "UInt128"
        case .staticBigInt:                return "StaticBigInt"

        case .float:                       return "Float"
        case .float16:                     return "Float16"
        case .float32:                     return "Float32"
        case .float64:                     return "Float64"
        case .float80:                     return "Float80"
        case .double:                      return "Double"

        case .character:                   return "Character"
        case .string:                      return "String"
        case .stringProtocol:              return "StringProtocol"
        case .staticString:                return "StaticString"
        case .substring:                   return "Substring"

        case .error:                       return "Error"
        case .never:                       return "Never"

        case .optional(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "Optional<\(ns)>"

        case .ref(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "Ref<\(ns)>"
        case .mutableRef(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "MutableRef<\(ns)>"

        case .simd2(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "SIMD2<\(ns)>"
        case .simd4(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "SIMD4<\(ns)>"
        case .simd8(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "SIMD8<\(ns)>"
        case .simd16(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "SIMD16<\(ns)>"
        case .simd32(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "SIMD32<\(ns)>"
        case .simd64(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "SIMD64<\(ns)>"

        case .array(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "Array<\(ns)>"
        case .arraySlice(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "ArraySlice<\(ns)>"
        case .contiguousArray(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "ContiguousArray<\(ns)>"
        case .inlineArray(let size, let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "InlineArray<\(size), \(ns)>"
        case .uniqueArray(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "UniqueArray<\(ns)>"

        case .range(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "Range<\(ns)>"
        case .closedRange(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "ClosedRange<\(ns)>"

        case .span(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "Span<\(ns)>"
        case .mutableSpan(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "MutableSpan<\(ns)>"
        case .outputSpan(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "OutputSpan<\(ns)>"
        case .rawSpan(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "RawSpan<\(ns)>"

        case .set(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "Set<\(ns)>"

        case .dictionary(let key, let value):
            guard let keyNS = key.namespace else { fatalError("unsupported: \(self)") }
            guard let valueNS = value.namespace else { fatalError("unsupported: \(self)") }
            return "Dictionary<\(keyNS), \(valueNS)>"

        case .checkedContinuation(let successType, let errorType):
            guard let successTypeNS = successType.namespace else { fatalError("unsupported: \(self)") }
            guard let errorTypeNS = errorType.namespace else { fatalError("unsupported: \(self)") }
            return "CheckedContinuation<\(successTypeNS), \(errorTypeNS)>"
        case .continuation(let successType, let errorType):
            guard let successTypeNS = successType.namespace else { fatalError("unsupported: \(self)") }
            guard let errorTypeNS = errorType.namespace else { fatalError("unsupported: \(self)") }
            return "Continuation<\(successTypeNS), \(errorTypeNS)>"
        case .result(let successType, let errorType):
            guard let successTypeNS = successType.namespace else { fatalError("unsupported: \(self)") }
            guard let errorTypeNS = errorType.namespace else { fatalError("unsupported: \(self)") }
            return "Result<\(successTypeNS), \(errorTypeNS)>"
        case .task(let successType, let failureType):
            guard let successTypeNS = successType.namespace else { fatalError("unsupported: \(self)") }
            guard let failureTypeNS = failureType.namespace else { fatalError("unsupported: \(self)") }
            return "Task<\(successTypeNS), \(failureTypeNS)>"
        case .taskGroup(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "TaskGroup<\(ns)>"
        case .throwingTaskGroup(let childTaskResult, let failureError):
            guard let childTaskResultNS = childTaskResult.namespace else { fatalError("unsupported: \(self)") }
            guard let failureErrorNS = failureError.namespace else { fatalError("unsupported: \(self)") }
            return "ThrowingTaskGroup<\(childTaskResultNS), \(failureErrorNS)>"
        case .throwingDiscardingTaskGroup(let lt):
            guard let ns = lt.namespace else { fatalError("unsupported: \(self)") }
            return "ThrowingDiscardingTaskGroup<\(ns)>"
        }
    }
}