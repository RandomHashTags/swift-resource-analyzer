
extension StringProtocol {
    package var literalType: LiteralType {
        return parseLiteralType(self)
    }
}

// MARK: parse
func parseLiteralType(
    _ input: some StringProtocol
) -> LiteralType {
    if input.last == "?" {
        return parseLiteralType(input[input.startIndex..<input.index(before: input.endIndex)])
    } else if input.hasPrefix("Swift.") {
        return parseLiteralType(input[input.index(input.startIndex, offsetBy: 6)...])
    } else if input.hasPrefix("Swift::") {
        return parseLiteralType(input[input.index(input.startIndex, offsetBy: 7)...])
    }
    return StandardLibraryLiteralType.parseStandardLibraryNoGenerics(input)
        ?? StandardLibraryLiteralType.parseStandardLibraryWithGenerics(input)
        ?? .external(String(input))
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