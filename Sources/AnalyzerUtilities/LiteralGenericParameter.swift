
public struct LiteralGenericParameter: Sendable, Hashable {
    public let name:String
    public internal(set) var conformances:[LiteralType]
    public internal(set) var equals:[LiteralType]

    public init(
        name: String,
        conformances: [LiteralType],
        equals: [LiteralType]
    ) {
        self.name = name
        self.conformances = conformances
        self.equals = equals
    }
}