
public struct LiteralGenericParameter: Sendable, Hashable {
    public let name:String
    public internal(set) var conformances:Set<LiteralType>
    public internal(set) var equals:[LiteralType]

    package init(
        name: String,
        conformances: Set<LiteralType>,
        equals: [LiteralType]
    ) {
        self.name = name
        self.conformances = conformances
        self.equals = equals
    }
}