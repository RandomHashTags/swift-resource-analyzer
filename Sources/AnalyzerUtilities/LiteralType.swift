
public enum LiteralType: Sendable, Hashable {
    case actor
    case additiveArithmetic

    case any

    case anyCollection
    case anyHashable
    case anyIndex
    case anyIterator
    case anyKeyPath
    case anyRandomAccessCollection
    case anySequence
    case binaryInteger
    case bitwiseCopyable
    case caseIterable
    case collection
    case comparable
    case copyable
    case decodable
    case decoder
    case durationProtocol
    case encodable
    case encoder
    case equatable
    case escapable
    case fixedWidthInteger
    case globalActor
    case hashable
    case iterable
    case iteratorProtocol
    case lazyCollectionProtocol
    case lazySequenceProtocol
    case numeric
    case randomAccessCollection
    case sendable
    case sequence
    case signedNumeric

    case boolean
    case byteOrder
    case continuousClock
    case duration
    case hasher
    case objectIdentifier
    case regexRepetitionBehavior
    case regexSemanticLevel
    case regexWordBoundaryKind
    case suspendingClock
    case systemRandomNumberGenerator
    case void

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
    case stringProtocol
    case staticString
    case substring

    case error
    case never

    indirect case existential(Self)
    indirect case opaque(Self)
    indirect case optional(Self)
    indirect case suppressed(LiteralType)
    indirect case borrowing(Self)
    indirect case consuming(Self)
    indirect case `inout`(Self)
    indirect case sending(Self)
    indirect case composition([Self])

    indirect case array(Self)
    indirect case arraySlice(Self)
    indirect case contiguousArray(Self)
    indirect case inlineArray(size: Int, Self)
    indirect case uniqueArray(Self)

    indirect case span(Self)
    indirect case mutableSpan(Self)
    indirect case outputSpan(Self)
    indirect case rawSpan(Self)

    indirect case set(Self)

    indirect case dictionary(key: Self, value: Self)

    indirect case result(successType: Self, errorType: Self)
    indirect case task(successType: Self, failureType: Self)

    // foundation essentials
    case foundationEssentialsDate
    case foundationEssentialsUUID

    case genericParameter(LiteralGenericParameter)
    case external(String)
}

// MARK: isIterable
extension LiteralType {
    /// Whether or not the type is iterable (conforms to `Iterable` or `Iterator`).
    package var isIterable: Bool {
        return isArray || isSet || isSpan
    }
}

// MARK: isArray
extension LiteralType {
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
extension LiteralType {
    package var isSet: Bool {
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
    package var isSpan: Bool {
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