
extension StandardLibraryLiteralType {
    package func returnType(forFunction: String) -> LiteralType? {
        switch forFunction {
        case "self":
            return .standardLibrary(self)
        default:
            break
        }
        switch self {
        case .int:
            return intReturnType(function: forFunction)
        default:
            return nil
        }
    }
}