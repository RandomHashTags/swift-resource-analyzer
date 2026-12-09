
import AnalyzerUtilities

package protocol StdlibPropertiesProtocol: Sendable, CaseIterable, RawRepresentable where RawValue == String {
    func isFunction() -> Bool
    func isInitializer() -> Bool
    func isComputedProperty() -> Bool
    func isStatic() -> Bool
    func isInstance() -> Bool

    func returnType(
        passedType: StandardLibraryLiteralType
    ) -> LiteralType
}

extension StdlibPropertiesProtocol {
    package func isFunction() -> Bool {
        return rawValue.firstIndex(of: "(") == nil
    }
    package func isComputedProperty() -> Bool {
        return !(isInitializer() || isFunction())
    }

    package func isInstance() -> Bool {
        return !isStatic()
    }
}