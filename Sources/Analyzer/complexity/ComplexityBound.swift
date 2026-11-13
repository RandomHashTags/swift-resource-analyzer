
import FoundationEssentials

package enum ComplexityBound: Sendable {
    case frameID(UUID)
    case integerLiteral(Int)
    case floatLiteral(Float)
    case localVariable(String)
    case localVariableElementCount(String)
    case unknown

    var complexityDescription: String {
        switch self {
        case .frameID(let uuid): return "frame(\(uuid.uuidString))"
        case .integerLiteral(let i): return "O(\(i))"
        case .floatLiteral(let f): return "O(\(f))"
        case .localVariable(let lv): return "O(\(lv))"
        case .localVariableElementCount(let lv): return "O(`\(lv).count`)"
        case .unknown: return "?"
        }
    }
}