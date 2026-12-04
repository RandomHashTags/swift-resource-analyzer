
package enum ArraySharedProperties: String, StdlibProperties {
    case count
    case endIndex
    case indices
    case isEmpty
    case mutableSpan
    case span
    case startIndex
    case underestimatedCount
}

// MARK: isFunction
extension ArraySharedProperties {
    package func isFunction() -> Bool {
        switch self {
        default:
            return false
        }
    }

    package func isInitializer() -> Bool {
        switch self {
        default:
            return false
        }
    }
}

// MARK: isStatic
extension ArraySharedProperties {
    package func isStatic() -> Bool {
        switch self {
        default:
            return false
        }
    }
}

// MARK: return type
extension ArraySharedProperties {
    package func returnType(
        passedType: StandardLibraryLiteralType
    ) -> LiteralType {
        /*let array = [Int]()
        let arraySlice = ArraySlice<Int>()
        let contiguousArray = ContiguousArray<Int>()
        let uniqueArray = UniqueArray<Int>()
        let inlineArray = [1 of Int](repeating: 0)*/
        switch self {
        case .count,
                .endIndex,
                .startIndex,
                .underestimatedCount:
            return .standardLibrary(.int)
        case .indices:
            return .standardLibrary(.range(.standardLibrary(.int)))
        case .isEmpty:
            return .standardLibrary(.bool)
        case .mutableSpan:
            switch passedType {
            case .array(let inner),
                    .arraySlice(let inner),
                    .contiguousArray(let inner),
                    .uniqueArray(let inner),
                    .inlineArray(_, let inner):
                return .standardLibrary(.mutableSpan(inner))
            default:
                fatalError("unsupported: \(passedType)")
            }
        case .span:
            switch passedType {
            case .array(let inner),
                    .arraySlice(let inner),
                    .contiguousArray(let inner),
                    .uniqueArray(let inner),
                    .inlineArray(_, let inner):
                return .standardLibrary(.span(inner))
            default:
                fatalError("unsupported: \(passedType)")
            }
        }
    }
}

// MARK: time complexity
extension ArraySharedProperties {
    package func timeComplexity(
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch self {
        case .count,
                .endIndex,
                .indices,
                .isEmpty,
                .mutableSpan,
                .span,
                .startIndex,
                .underestimatedCount:
            switch args {
                case "": return oneTimeComplexity()
                default: return nil
            }
        }
    }
}