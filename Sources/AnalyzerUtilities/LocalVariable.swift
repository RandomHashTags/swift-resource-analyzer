
public struct LocalVariable: Sendable, Equatable {
    public let name:String
    public let type:LiteralType
    package var value:String? = nil

    public init(
        name: String,
        type: LiteralType
    ) {
        self.name = name
        self.type = type
    }

    public var standardType: StandardLibraryLiteralType? {
        if case let .standardLibrary(t) = type {
            return t
        }
        return nil
    }
}