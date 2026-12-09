
import AnalyzerUtilities

package enum BoolProperties: String, StdlibPropertiesProtocol {
    case random
    case toggle

    case initializer1 = ""
    case initializer2 = "init"
}

// MARK: isFunction
extension BoolProperties {
    package func isFunction() -> Bool {
        switch self {
        case .random,
                .toggle:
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
extension BoolProperties {
    package func isStatic() -> Bool {
        switch self {
        case .random:
            return true
        default:
            return false
        }
    }
}

// MARK: return type
extension BoolProperties {
    package func returnType(
        passedType: StandardLibraryLiteralType
    ) -> LiteralType {
        switch self {
        case .random:
            return .standardLibrary(.bool)
        case .toggle:
            return .standardLibrary(.void)
        case .initializer1, .initializer2:
            return .standardLibrary(.void)
        }
    }
}