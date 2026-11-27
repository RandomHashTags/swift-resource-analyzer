
extension StringProtocol {
    package var literalType: LiteralType {
        return parseLiteralType(self)
    }
}

// MARK: parse
func parseLiteralType(
    _ input: some StringProtocol
) -> LiteralType {
    if let type = StandardLibraryLiteralType.parse(String(input)) {
        return type
    }
    if input.starts(with: "some ") {
        let nestedType = parseLiteralType(String(input[
            input.index(input.startIndex, offsetBy: 5)..<input.endIndex
        ]))
        return .opaque(nestedType)
    }
    if input.starts(with: "any ") {
        let nestedType = parseLiteralType(String(input[
            input.index(input.startIndex, offsetBy: 4)..<input.endIndex
        ]))
        return .existential(nestedType)
    }
    return .external(String(input))
}

// MARK: generics
func parseGenerics(_ input: some StringProtocol) -> [LiteralType] {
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
            array.append(parseLiteralType(value))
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
                array.append(parseLiteralType(input[startIndex..<targetIndex]))
            }
        default:
            if char.isWhitespace && depth == 0 {
                startIndex = targetIndex
            }
        }
    }
    array.append(parseLiteralType(input[startIndex..<input.endIndex]))
    return array
}