
package struct LocalVariable: Sendable, Equatable {
    package let name:String
    package let type:LiteralType
    package var value:String? = nil

    package init(
        name: String,
        type: LiteralType
    ) {
        self.name = name
        self.type = type
    }

    package var standardType: StandardLibraryLiteralType? {
        if case let .standardLibrary(t) = type {
            return t
        }
        return nil
    }
}