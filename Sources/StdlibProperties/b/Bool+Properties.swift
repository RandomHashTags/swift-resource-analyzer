
import AnalyzerUtilities

package enum BoolProperties: String, StdlibPropertiesProtocol {
    case random      = "random()"
    case randomUsing = "random(using:)"
    case toggle      = "toggle()"

    case initializer1 = "()"
    case initializer2 = "(_:)"
    case initializer3 = "(booleanLiteral:)"
    case initializer4 = "(from:)"
}

// MARK: isFunction
extension BoolProperties {
    package func isInitializer() -> Bool {
        switch self {
        case .initializer1,
                .initializer2,
                .initializer3,
                .initializer4:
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
        case .random,
                .randomUsing:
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
        case .random,
                .randomUsing:
            return .standardLibrary(.bool)
        case .toggle:
            return .standardLibrary(.void)
        case .initializer1,
                .initializer2,
                .initializer3,
                .initializer4:
            return .standardLibrary(.void)
        }
    }
}