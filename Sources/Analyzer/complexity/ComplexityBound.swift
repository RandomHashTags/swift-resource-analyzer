
import FoundationEssentials

package enum ComplexityBound: Sendable {
    case frameID(UUID)
    case integerLiteral(Int)
    case floatLiteral(Float)
    case localVariable(String)
    case localVariableElementCount(String)
    case unknown
}