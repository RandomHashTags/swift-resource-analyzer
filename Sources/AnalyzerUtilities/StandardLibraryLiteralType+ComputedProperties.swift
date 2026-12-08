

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