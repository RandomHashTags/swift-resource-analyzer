
// MARK: parse
extension StandardLibraryLiteralType {
    package static func parse(
        input: String,
        generics: Set<LiteralGenericParameter>
    ) -> LiteralType? {
        guard let key = input.split(separator: "(").first?.split(separator: ".").first else { return nil }
        let trimmed = String(key)
        //print("StandardLibraryLiteralType.parse;input=\(input)")

        if trimmed.last == "?" {
            return .standardLibrary(.optional(parseLiteralType(
                input: String(trimmed[trimmed.startIndex..<trimmed.index(before: trimmed.endIndex)]),
                generics: generics
            )))
        }
        if trimmed == "Swift", input.hasPrefix("Swift.") {
            if let type = parse(
                input: String(input[input.index(trimmed.startIndex, offsetBy: 6)...]),
                generics: generics
            ) {
                return type
            }
            fatalError("unsupported: \(input)")
        }
        if trimmed.hasPrefix("Swift::") {
            if let type = parse(
                input: String(trimmed[trimmed.index(trimmed.startIndex, offsetBy: 7)...]),
                generics: generics
            ) {
                return type
            }
            fatalError("unsupported: \(trimmed)")
        }
        if trimmed.starts(with: "some "), let nestedType = parse(
            input: String(trimmed[trimmed.index(trimmed.startIndex, offsetBy: 5)..<trimmed.endIndex]),
            generics: generics
        ) {
            return .opaque(nestedType)
        }
        if trimmed.starts(with: "any "), let nestedType = parse(
            input: String(trimmed[trimmed.index(trimmed.startIndex, offsetBy: 4)..<trimmed.endIndex]),
            generics: generics
        ) {
            return .existential(nestedType)
        }
        return parseNoGenerics(trimmed) ?? parseWithGenerics(input: trimmed, generics: generics)
    }
}

// MARK: no generics
extension StandardLibraryLiteralType {
    package static func parseNoGenerics(
        _ input: String
    ) -> LiteralType? {
        guard let type = _parseNoGenerics(input) else { return nil }
        return .standardLibrary(type)
    }
}

// MARK: generics
extension StandardLibraryLiteralType {
    package static func parseWithGenerics(
        input: some StringProtocol,
        generics: Set<LiteralGenericParameter>
    ) -> LiteralType? {
        guard let type = _parseWithGenerics(input: input, generics: generics) else { return nil }
        return .standardLibrary(type)
    }
}