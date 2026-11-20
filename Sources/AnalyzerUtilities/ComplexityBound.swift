
package enum ComplexityBound: Sendable {
    case integerLiteral(Int)
    case floatLiteral(Float)
    case external(_ symbol: String)
    case localVariable(String)
    case localVariableElementCount(String)
    indirect case maximum([Self])
    indirect case summation([Self])
    case unknown

    var complexityDescription: String {
        switch self {
        case .integerLiteral(let i):
            return "O(\(i))"
        case .floatLiteral(let f):
            return "O(\(f))"
        case .external(let symbol):
            return "O(`\(symbol)`)"
        case .localVariable(let lv):
            return "O(\(lv))"
        case .localVariableElementCount(let lv):
            return "O(`\(lv).count`)"
        case .maximum(let bounds):
            return "O(max(\(bounds.map({ $0.complexityDescription }).joined(separator: ", "))))"
        case .summation(let bounds):
            return "O(\(bounds.map({ $0.complexityDescription }).joined(separator: " + ")))"
        case .unknown:
            return "?"
        }
    }
}

// MARK: simplify
extension [ComplexityBound] {
    package mutating func simplify() {
        removeAll(where: {
            if case .integerLiteral = $0 {
                return true
            }
            if case .floatLiteral = $0 {
                return true
            }
            if case let .maximum(inner) = $0 {
                return inner.isEmpty
            }
            return false
        })
        for i in indices {
            if case var .maximum(inner1) = self[i] {
                inner1.simplify()
                self[i] = inner1.isEmpty ? .integerLiteral(1) : inner1.count == 1 ? inner1[0] : .maximum(inner1)
            }
        }
    }
}