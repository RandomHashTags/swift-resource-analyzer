
package enum ComplexityBound: Sendable, Equatable {
    case integerLiteral(Int)
    case floatLiteral(Float)
    case external(_ symbol: String)
    case missingStandardLibrary(_ symbol: String)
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
        case .external(let symbol), .missingStandardLibrary(let symbol):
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

// MARK: maximum
extension ComplexityBound {
    func denest() -> [ComplexityBound] {
        switch self {
        case .maximum(let a): return a.flatMap({ $0.denest() })
        default: return [self]
        }
    }
}

// MARK: simplify
extension ComplexityBound {
    package func takeHighest(other bound: Self) -> Self {
        if self == .unknown || bound == .unknown {
            return .unknown
        }
        if self == bound {
            return self
        }

        if case let .integerLiteral(l) = self {
            if case let .integerLiteral(r) = bound {
                return .integerLiteral(max(l, r))
            }
            if case let .floatLiteral(r) = bound {
                return .floatLiteral(max(Float(l), r))
            }
            return bound
        }
        if case let .floatLiteral(l) = self {
            if case let .integerLiteral(r) = bound {
                return .floatLiteral(max(l, Float(r)))
            }
            if case let .floatLiteral(r) = bound {
                return .floatLiteral(max(l, r))
            }
            return bound
        }
        if case let .localVariableElementCount(l) = self {
            if case .localVariable = bound {
                return .maximum([self, bound])
            }
            if case let .localVariableElementCount(r) = bound {
                if l == r {
                    return self
                }
            }
        }
        if case var .maximum(l) = self {
            if case let .maximum(r) = bound {
                return .maximum(l + r)
            }
            l.append(bound)
            return .maximum(l)
        }
        return .maximum([self, bound])
    }
}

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
            if case var .maximum(inner) = self[i] {
                inner.simplify()
                self[i] = inner.isEmpty ? .integerLiteral(1) : inner.count == 1 ? inner[0] : .maximum(inner)
            }
        }
    }
}