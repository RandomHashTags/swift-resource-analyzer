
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
        case .integerLiteral(let i): return "\(i)"
        case .floatLiteral(let f): return "\(f)"
        case .localVariable(let lv): return lv
        case .localVariableElementCount(let lvec): return "elementCountForLocalVariable(\(lvec))"
        case .unknown: return "?"
        }
    }
}