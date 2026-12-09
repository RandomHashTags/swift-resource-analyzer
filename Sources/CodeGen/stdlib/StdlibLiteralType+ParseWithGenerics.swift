
func parseWithGenericsString(preamble: String) -> String {
    let (_, stdLibTypesWithOneGeneric, stdLibTypesWithMultipleGenerics) = standardLibraryTypesSortedByGenerics
    return """
\(preamble)
extension StandardLibraryLiteralType {
    package static func _parseWithGenerics(
        input: some StringProtocol,
        generics: Set<LiteralGenericParameter>
    ) -> StandardLibraryLiteralType? {
        guard let degeneric = input.split(separator: "<").first else { return nil }
        switch degeneric {

        // single generic
        case \(stdLibTypesWithOneGeneric.map({ "\"\($0.namespace)\"" }).joined(separator: ",\n                "))
                :
            let nestedType = parseLiteralType(
                input: input[input.index(after: input.firstIndex(of: "<")!)..<input.index(before: input.endIndex)],
                generics: generics
            )
            switch degeneric {
            \(stdLibTypesWithOneGeneric.map({ "case \"\($0.namespace)\": return .\($0.camelCaseName)(nestedType)" }).joined(separator: "\n            "))
            default: fatalError("unsupported: \\(degeneric)")
            }
        case "InlineArray":
            break // TODO: fixme
        
        // multiple generics
        case \(stdLibTypesWithMultipleGenerics.map({ "\"\($0.namespace)\"" }).joined(separator: ",\n            "))
                :
            let generics = parseGenerics(
                input: input[input.index(after: input.firstIndex(of: "<")!)..<input.index(before: input.endIndex)],
                generics: generics
            )
            switch degeneric {
            \(stdLibTypesWithMultipleGenerics.map({
                "case \"\($0.namespace)\": return .\($0.camelCaseName)(\($0.generics.enumerated().map({ "\($0.element.camelCaseName): generics[\($0.offset)]" }).joined(separator: ", ")))"
            }).joined(separator: "\n            "))
            default: fatalError("unsupported: \\(degeneric)")
            }
        default:
            if input.first == "[" && input.last == "]" {
                if input.contains(":") {
                    // dictionary
                } else if input.contains(" of ") {
                    let slices = input[input.index(after: input.startIndex)..<input.index(before: input.endIndex)].split(separator: " of ")
                    let sizeSlice = slices[0]
                    let elementSlice = slices[1]
                    if let size = Int(sizeSlice) {
                        let elementType = parseLiteralType(input: elementSlice, generics: generics)
                        return .inlineArray(count: size, element: elementType)
                    } else {
                        fatalError("unsupported: \\(input)")
                    }
                } else {
                    let nestedType = parseLiteralType(
                        input: input[input.index(after: input.startIndex)..<input.index(before: input.endIndex)],
                        generics: generics
                    )
                    return .array(nestedType)
                }
            }
        }
        return nil
    }
}
"""
}