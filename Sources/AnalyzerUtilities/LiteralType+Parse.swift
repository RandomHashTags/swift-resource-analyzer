
extension StringProtocol {
    package func literalType(generics: Set<LiteralGenericParameter>) -> LiteralType {
        return parseLiteralType(input: self, generics: generics)
    }
}

// MARK: parse
func parseLiteralType(
    input: some StringProtocol,
    generics: Set<LiteralGenericParameter>
) -> LiteralType {
    if let type = StandardLibraryLiteralType.parse(input: String(input), generics: generics) {
        return type
    }
    if input.starts(with: "some ") {
        let nestedType = parseLiteralType(
            input: String(input[
                input.index(input.startIndex, offsetBy: 5)..<input.endIndex
            ]),
            generics: generics
        )
        return .opaque(nestedType)
    }
    if input.starts(with: "any ") {
        let nestedType = parseLiteralType(
            input: String(input[
                input.index(input.startIndex, offsetBy: 4)..<input.endIndex
            ]),
            generics: generics
        )
        return .existential(nestedType)
    }
    if let generic = generics.first(where: { $0.name == input }) {
        return .genericParameter(generic)
    }
    return .external(String(input))
}

// MARK: generics
func parseGenerics(
    input: some StringProtocol,
    generics: Set<LiteralGenericParameter>
) -> [LiteralType] {
    var array = [LiteralType]()
    guard input.contains("<") else {
        let values = input.split(separator: ",")
        for var value in values {
            while value.first?.isWhitespace ?? false {
                value.removeFirst()
            }
            while value.last?.isWhitespace ?? false {
                value.removeLast()
            }
            array.append(parseLiteralType(input: value, generics: generics))
        }
        return array
    }
    var startIndex = input.startIndex
    var depth = 0
    for offset in 0..<input.count {
        let targetIndex = input.index(input.startIndex, offsetBy: offset)
        let char = input[targetIndex]
        switch char {
        case "<": depth += 1
        case ">": depth -= 1
        case ",":
            if depth == 0 {
                array.append(parseLiteralType(input: input[startIndex..<targetIndex], generics: generics))
            }
        default:
            if char.isWhitespace && depth == 0 {
                startIndex = targetIndex
            }
        }
    }
    array.append(parseLiteralType(input: input[startIndex..<input.endIndex], generics: generics))
    return array
}