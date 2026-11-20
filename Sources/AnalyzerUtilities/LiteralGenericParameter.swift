
public struct LiteralGenericParameter: Sendable, Hashable {
    public let name:String
    public internal(set) var conformsTo:[LiteralType]
    public internal(set) var equals:[LiteralType]

    public init(
        name: String,
        conformsTo: [LiteralType],
        equals: [LiteralType]
    ) {
        self.name = name
        self.conformsTo = conformsTo
        self.equals = equals
    }
}