
extension StringProtocol {
    package var literalType: LiteralType {
        return parse(self)
    }
}

// MARK: parse
private func parse(
    _ input: some StringProtocol
) -> LiteralType {
    if input.last == "?" {
        return parse(input[input.startIndex..<input.index(before: input.endIndex)])
    } else if input.hasPrefix("Swift.") {
        return parse(input[input.index(input.startIndex, offsetBy: 6)...])
    } else if input.hasPrefix("Swift::") {
        return parse(input[input.index(input.startIndex, offsetBy: 7)...])
    }
    return parseStandardLibraryNoGenerics(input) ?? parseStandardLibraryWithGenerics(input) ?? .external(String(input))
}

// MARK: std lib
private func parseStandardLibraryNoGenerics(
    _ input: some StringProtocol
) -> LiteralType? {
    switch input {
    case "Actor":                       return .actor
    case "AdditiveArithmetic":          return .additiveArithmetic
    case "Any":                         return .any
    case "AnyCollection":               return .anyCollection
    case "AnyHashable":                 return .anyHashable
    case "AnyIndex":                    return .anyIndex
    case "AnyIterator":                 return .anyIterator
    case "AnyKeyPath":                  return .anyKeyPath
    case "AnyRandomAccessCollection":   return .anyRandomAccessCollection
    case "AnySequence":                 return .anySequence
    case "BinaryInteger":               return .binaryInteger
    case "BitwiseCopyable":             return .bitwiseCopyable
    case "CaseIterable":                return .caseIterable
    case "Codable":                     return .codable
    case "CodingKey":                   return .codingKey
    case "Collection":                  return .collection
    case "Comparable":                  return .comparable
    case "Copyable":                    return .copyable
    case "CustomStringConvertible":     return .customStringConvertible
    case "Decodable":                   return .decodable
    case "Decoder":                     return .decoder
    case "DurationProtocol":            return .durationProtocol
    case "Encodable":                   return .encodable
    case "Encoder":                     return .encoder
    case "Escapable":                   return .escapable
    case "Equatable":                   return .equatable
    case "FixedWidthInteger":           return .fixedWidthInteger
    case "GlobalActor":                 return .globalActor
    case "Hashable":                    return .hashable
    case "Iterable":                    return .iterable
    case "IteratorProtocol":            return .iteratorProtocol
    case "LazyCollectionProtocol":      return .lazyCollectionProtocol
    case "LazySequenceProtocol":        return .lazySequenceProtocol
    case "Numeric":                     return .numeric
    case "RandomAccessCollection":      return .randomAccessCollection
    case "Sendable":                    return .sendable
    case "Sequence":                    return .sequence
    case "SignedNumeric":               return .signedNumeric

    case "Bool":                        return .boolean
    case "ByteOrder":                   return .byteOrder
    case "CodingUserInfoKey":           return .codingUserInfoKey
    case "CommandLine":                 return .commandLine
    case "ContinuousClock":             return .continuousClock
    case "DiscardingTaskGroup":         return .discardingTaskGroup
    case "Duration":                    return .duration
    case "Hasher":                      return .hasher
    case "ObjectIdentifier":            return .objectIdentifier
    case "RegexRepetitionBehavior":     return .regexRepetitionBehavior
    case "RegexSemanticLevel":          return .regexSemanticLevel
    case "RegexWordBoundaryKind":       return .regexWordBoundaryKind
    case "SuspendingClock":             return .suspendingClock
    case "SystemRandomNumberGenerator": return .systemRandomNumberGenerator
    case "Void":                        return .void

    case "Int":                         return .int
    case "Int8":                        return .int8
    case "Int16":                       return .int16
    case "Int32":                       return .int32
    case "Int64":                       return .int64
    case "Int128":                      return .int128
    case "UInt":                        return .uint
    case "UInt8":                       return .uint8
    case "UInt16":                      return .uint16
    case "UInt32":                      return .uint32
    case "UInt64":                      return .uint64
    case "UInt128":                     return .uint128
    case "StaticBigInt":                return .staticBigInt

    case "Float":                       return .float
    case "Float16":                     return .float16
    case "Float32":                     return .float32
    case "Float64":                     return .float64
    case "Float80":                     return .float80
    case "Double":                      return .double

    case "Character":                   return .character
    case "String":                      return .string
    case "StringProtocol":              return .stringProtocol
    case "StaticString":                return .staticString
    case "Substring":                   return .substring

    case "Error":                       return .error
    case "Never":                       return .never
    default:
        if input.starts(with: "some ") {
            let nestedType = parse(input[
                input.index(input.startIndex, offsetBy: 5)..<input.endIndex
            ])
            return .opaque(nestedType)
        } else if input.starts(with: "any ") {
            let nestedType = parse(input[
                input.index(input.startIndex, offsetBy: 4)..<input.endIndex
            ])
            return .existential(nestedType)
        }
        return nil
    }
}

// MARK: std lib + generics
private func parseStandardLibraryWithGenerics(_ input: some StringProtocol) -> LiteralType? {
    let degeneric = input.split(separator: "<")[0]
    switch degeneric {

    // single generic
    case "Array",
            "ArraySlice",
            "ContiguousArray",
            "UniqueArray",
            "Span",
            "MutableSpan",
            "OutputSpan",
            "RawSpan",
            "Set",
            "Ref",
            "MutableRef",
            "Optional",
            "SIMD2",
            "SIMD4",
            "SIMD8",
            "SIMD16",
            "SIMD32",
            "SIMD64",
            "TaskGroup",
            "ThrowingDiscardingTaskGroup":
        let nestedType = parse(input[
            input.index(after: input.firstIndex(of: "<")!)..<input.index(before: input.endIndex)
        ])
        switch degeneric {
        case "Array":                       return .array(nestedType)
        case "ArraySlice":                  return .arraySlice(nestedType)
        case "ContiguousArray":             return .contiguousArray(nestedType)
        case "UniqueArray":                 return .uniqueArray(nestedType)
        case "Span":                        return .span(nestedType)
        case "MutableSpan":                 return .mutableSpan(nestedType)
        case "OutputSpan":                  return .outputSpan(nestedType)
        case "RawSpan":                     return .rawSpan(nestedType)
        case "Set":                         return .set(nestedType)
        case "Ref":                         return .ref(nestedType)
        case "MutableRef":                  return .mutableRef(nestedType)
        case "Optional":                    return .optional(nestedType)
        case "SIMD2":                       return .simd2(nestedType)
        case "SIMD4":                       return .simd4(nestedType)
        case "SIMD8":                       return .simd8(nestedType)
        case "SIMD16":                      return .simd16(nestedType)
        case "SIMD32":                      return .simd32(nestedType)
        case "SIMD64":                      return .simd64(nestedType)
        case "TaskGroup":                   return .taskGroup(nestedType)
        case "ThrowingDiscardingTaskGroup": return .throwingDiscardingTaskGroup(nestedType)
        default:                            fatalError("unsupported: \(degeneric)")
        }
    case "InlineArray":
        break // TODO: fixme
    
    // multiple generics
    case "CheckedContinuation",
            "Continuation",
            "Dictionary",
            "Result",
            "Task",
            "ThrowingTaskGroup":
        let generics = parseGenerics(input[input.index(after: input.firstIndex(of: "<")!)..<input.index(before: input.endIndex)])
        switch degeneric {
        case "CheckedContinuation": return .checkedContinuation(successType: generics[0], errorType: generics[1])
        case "Continuation":        return .continuation(successType: generics[0], errorType: generics[1])
        case "Dictionary":          return .dictionary(key: generics[0], value: generics[1])
        case "Result":              return .result(successType: generics[0], errorType: generics[1])
        case "Task":                return .task(successType: generics[0], failureType: generics[1])
        case "ThrowingTaskGroup":   return .throwingTaskGroup(childTaskResult: generics[0], failureError: generics[1])
        default:                    fatalError("unsupported: \(degeneric)")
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
                    let elementType = parse(elementSlice)
                    return .inlineArray(size: size, elementType)
                } else {
                    fatalError("unsupported: \(input)")
                }
            } else {
                let nestedType = parse(input[
                    input.index(after: input.startIndex)..<input.index(before: input.endIndex)
                ])
                return .array(nestedType)
            }
        }
    }
    return nil
}

// MARK: generics
private func parseGenerics(_ input: some StringProtocol) -> [LiteralType] {
    var array = [LiteralType]()
    guard input.contains("<") else {
        let values = input.split(separator: ",")
        for var value in values {
            while value.first?.isWhitespace ?? false {
                value.removeFirst()
            }
            while value.last?.isWhitespace ?? false {
                value.removeLast()
            }
            array.append(parse(value))
        }
        return array
    }
    var startIndex = input.startIndex
    var depth = 0
    for offset in 0..<input.count {
        let targetIndex = input.index(input.startIndex, offsetBy: offset)
        let char = input[targetIndex]
        switch char {
        case "<": depth += 1
        case ">": depth -= 1
        case ",":
            if depth == 0 {
                array.append(parse(input[startIndex..<targetIndex]))
            }
        default:
            if char.isWhitespace && depth == 0 {
                startIndex = targetIndex
            }
        }
    }
    array.append(parse(input[startIndex..<input.endIndex]))
    return array
}