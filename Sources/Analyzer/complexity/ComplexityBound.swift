
import FoundationEssentials

package enum ComplexityBound: Sendable {
    case frameID(UUID)
    case literal(Int)
    case localVariable(String)
    case unknown
}