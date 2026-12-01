
enum StaticStringProperties: String, StdlibProperties {
    case initializer1 = ""
    case initializer2 = "init"
}

// MARK: isFunction
extension StaticStringProperties {
    func isFunction() -> Bool {
        switch self {
        default:
            return false
        }
    }

    func isInitializer() -> Bool {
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
    func isStatic() -> Bool {
        switch self {
        default:
            return false
        }
    }
}

// MARK: return types
extension StaticStringProperties {
    func returnType(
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
    func timeComplexity(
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