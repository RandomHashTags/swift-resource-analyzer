
package protocol StdlibProperties: Sendable, CaseIterable {
    func isFunction() -> Bool
    func isInitializer() -> Bool
    func isComputedProperty() -> Bool
    func isStatic() -> Bool
    func isInstance() -> Bool

    func returnType(
        passedType: StandardLibraryLiteralType
    ) -> LiteralType

    func timeComplexity(
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)?
}

extension StdlibProperties {
    package func isComputedProperty() -> Bool {
        return !(isInitializer() || isFunction())
    }

    package func isInstance() -> Bool {
        return !isStatic()
    }
}