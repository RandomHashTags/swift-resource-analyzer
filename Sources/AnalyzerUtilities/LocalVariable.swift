
public struct LocalVariable: Sendable, Equatable {
    public let name:String
    public let type:LiteralType

    public init(
        name: String,
        type: LiteralType
    ) {
        self.name = name
        self.type = type
    }
}