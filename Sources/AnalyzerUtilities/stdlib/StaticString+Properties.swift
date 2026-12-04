
package enum StaticStringProperties: String, StdlibProperties {
    case initializer1 = ""
    case initializer2 = "init"
}

// MARK: isFunction
extension StaticStringProperties {
    package func isFunction() -> Bool {
        switch self {
        default:
            return false
        }
    }

    package func isInitializer() -> Bool {
        switch self {
        case .initializer1, .initializer2:
            return true
        default:
            return false
        }
    }
}

// MARK: isStatic
extension StaticStringProperties {
    package func isStatic() -> Bool {
        switch self {
        default:
            return false
        }
    }
}

// MARK: return types
extension StaticStringProperties {
    package func returnType(
        passedType: StandardLibraryLiteralType
    ) -> LiteralType {
        switch self {
        case .initializer1, .initializer2:
            return .standardLibrary(.void)
        }
    }
}

// MARK: time complexity
extension StaticStringProperties {
    package func timeComplexity(
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch self {
        case .initializer1:
            switch args {
            case "(extendedGraphemeClusterLiteral:)",
                    "(stringLiteral:)",
                    "(unicodeScalarLiteral:)":
                return oneTimeComplexity()
            default:
                return nil
            }
        default:
            return nil
        }
    }
}