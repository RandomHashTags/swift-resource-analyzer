
package struct LiteralGenericParameter: Sendable, Hashable {
    package let name:String
    package internal(set) var conformances:Set<LiteralType>
    package internal(set) var equals:[LiteralType]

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