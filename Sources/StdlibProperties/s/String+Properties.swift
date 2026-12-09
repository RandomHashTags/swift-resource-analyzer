
import AnalyzerUtilities

package enum StringProperties: String, StdlibPropertiesProtocol {
    case append
    case codingKey
    case count
    case customMirror

    case debugDescription
    case description
    case distance

    case encode
    
    case first

    case hash
    case hashValue
    case hasPrefix
    case hasSuffix

    case initializer1 = ""
    case initializer2 = "init"

    case isContiguousUTF8
    case isEmpty
    case isTriviallyIdentical

    case last
    case lowercased

    case makeContiguousUTF8

    case remove
    case removeAll
    case removeFirst
    case removeLast
    case removeSubrange
    case replaceSubrange
    case reserveCapacity

    case uppercased
    case utf8CString
    case utf8Span
}

// MARK: isFunction
extension StringProperties {
    package func isFunction() -> Bool {
        switch self {
        case .append,
                .distance,
                .encode,
                .hash,
                .hasPrefix,
                .hasSuffix,
                .isTriviallyIdentical,
                .makeContiguousUTF8,
                .remove,
                .removeAll,
                .removeFirst,
                .removeLast,
                .removeSubrange,
                .replaceSubrange,
                .reserveCapacity:
            return true
        default:
            return false
        }
    }

    package func isInitializer() -> Bool {
        switch self {
        case .initializer1,
                .initializer2:
            return true
        default:
            return false
        }
    }
}

// MARK: isStatic
extension StringProperties {
    package func isStatic() -> Bool {
        switch self {
        default:
            return false
        }
    }
}

// MARK: return type
extension StringProperties {
    package func returnType(
        passedType: StandardLibraryLiteralType
    ) -> LiteralType {
        switch self {
        case .append,
                .encode,
                .hash,
                .initializer1, .initializer2,
                .makeContiguousUTF8,
                .removeAll,
                .removeSubrange,
                .replaceSubrange,
                .reserveCapacity:
            return .standardLibrary(.void)

        case .codingKey:
            return .existential(.standardLibrary(.codingKey))
        case .count,
                .distance,
                .hashValue:
            return .standardLibrary(.int)
        case .customMirror:
            return .standardLibrary(.mirror)

        case .debugDescription,
                .description,
                .lowercased,
                .uppercased:
            return .standardLibrary(.string)
        
        case .first,
                .last:
            return .standardLibrary(.optional(.standardLibrary(.character)))
        
        case .hasPrefix,
                .hasSuffix,
                .isContiguousUTF8,
                .isEmpty,
                .isTriviallyIdentical:
            return .standardLibrary(.bool)
        
        case .remove,
                .removeFirst,
                .removeLast:
            return .standardLibrary(.character)
        
        case .utf8CString:
            return .standardLibrary(.contiguousArray(.standardLibrary(.cChar)))
        case .utf8Span:
            return .standardLibrary(.utf8Span)
        }
    }
}