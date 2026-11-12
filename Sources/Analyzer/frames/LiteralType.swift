
enum LiteralType: Sendable, Equatable {
    case any

    case anyCollection
    case anyHashable
    case anyIndex
    case anyIterator
    case anyKeyPath
    case anyRandomAccessCollection
    case anySequence
    case binaryInteger
    case caseIterable
    case collection
    case comparable
    case equatable
    case fixedWidthInteger
    case hashable
    case iterable
    case iteratorProtocol
    case lazyCollectionProtocol
    case lazySequenceProtocol
    case randomAccessCollection
    case sequence

    case boolean
    case continuousClock
    case duration
    case hasher
    case regexRepetitionBehavior
    case regexSemanticLevel
    case regexWordBoundaryKind
    case suspendingClock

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
    case double

    case character
    case string
    case stringProtocol
    case staticString
    case substring

    case error
    case never

    indirect case existential(LiteralType)
    indirect case opaque(LiteralType)
    indirect case optional(LiteralType)
    indirect case noncopyable(LiteralType)
    indirect case nonescapable(LiteralType)

    indirect case array(LiteralType)
    indirect case arraySlice(LiteralType)
    indirect case contiguousArray(LiteralType)
    indirect case inlineArray(size: Int, LiteralType)
    indirect case uniqueArray(LiteralType)

    indirect case span(LiteralType)
    indirect case mutableSpan(LiteralType)
    indirect case outputSpan(LiteralType)
    indirect case rawSpan(LiteralType)

    indirect case set(LiteralType)

    indirect case dictionary(key: LiteralType, value: LiteralType)

    indirect case result(successType: LiteralType, errorType: LiteralType)
    indirect case task(successType: LiteralType, failureType: LiteralType)

    // foundation essentials
    case foundationEssentialsDate
    case foundationEssentialsUUID

    case external(String)
}

// MARK: isIterable
extension LiteralType {
    /// Whether or not the type is iterable (conforms to `Iterable` or `Iterator`).
    var isIterable: Bool {
        return isArray || isSet || isSpan
    }
}

// MARK: isArray
extension LiteralType {
    var isArray: Bool {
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
extension LiteralType {
    var isSet: Bool {
        switch self {
        case .set:
            return true
        default:
            return false
        }
    }
}

// MARK: isSpan
extension LiteralType {
    var isSpan: Bool {
        switch self {
        case .span,
                .mutableSpan,
                .outputSpan,
                .rawSpan:
            return true
        default:
            return false
        }
    }
}