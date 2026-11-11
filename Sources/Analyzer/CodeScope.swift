
import FoundationEssentials

package enum CodeScope {
    case global
    case frameID(UUID)
    case item(type: String, item: String, isStatic: Bool)
}