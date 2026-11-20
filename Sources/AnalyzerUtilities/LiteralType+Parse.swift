
extension StringProtocol {
    package var literalType: LiteralType {
        return parse(self)
    }
}

// standard lib
private func parse(_ input: some StringProtocol) -> LiteralType {
    if input.last == "?" {
        return parse(input[input.startIndex..<input.index(before: input.endIndex)])
    }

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
    case "Collection":                  return .collection
    case "Comparable":                  return .comparable
    case "Copyable":                    return .copyable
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
    case "ContinuousClock":             return .continuousClock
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
        let generics = input.split(separator: "<")
        let degeneric = generics[0]
        switch degeneric {
        case "Array",
                "ArraySlice",
                "ContiguousArray",
                "UniqueArray",
                "Span",
                "MutableSpan",
                "OutputSpan",
                "RawSpan":
            let nestedType = parse(input[
                input.index(after: input.firstIndex(of: "<")!)..<input.index(before: input.endIndex)
            ])
            switch degeneric {
            case "Array":           return .array(nestedType)
            case "ArraySlice":      return .arraySlice(nestedType)
            case "ContiguousArray": return .contiguousArray(nestedType)
            case "UniqueArray":     return .uniqueArray(nestedType)
            case "Span":            return .span(nestedType)
            case "MutableSpan":     return .mutableSpan(nestedType)
            case "OutputSpan":      return .outputSpan(nestedType)
            case "RawSpan":         return .rawSpan(nestedType)
            default:                fatalError("unsupported: \(degeneric)")
            }
        case "Set":
            let nestedType = parse(input[
                input.index(after: input.firstIndex(of: "<")!)..<input.index(before: input.endIndex)
            ])
            return .set(nestedType)
        case "Optional":
            let nestedType = parse(input[
                input.index(after: input.firstIndex(of: "<")!)..<input.index(before: input.endIndex)
            ])
            return .optional(nestedType)
        case "InlineArray":
            break // TODO: fixme
        case "Result":
            break // TODO: fixme
        case "Task":
            break // TODO: fixme
        default:
            if input.first == "[" && input.last == "]" {
                if input.contains(":") {
                    // dictionary
                } else if input.contains(" of ") {
                    let slices  = input[input.index(after: input.startIndex)..<input.index(before: input.endIndex)].split(separator: " of ")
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
            } else if input.starts(with: "some ") {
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
        }
    }
    return .external(String(input))
}