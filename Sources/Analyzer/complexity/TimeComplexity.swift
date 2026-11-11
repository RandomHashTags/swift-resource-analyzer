
import FoundationEssentials

package struct TimeComplexity: Sendable {
    //package internal(set) var representation:MathFunction

    package internal(set) var items:[UUID:TimeComplexity]

    package internal(set) var isKnown:Bool

    init(
        items: [UUID:TimeComplexity] = [:],
        isKnown: Bool = false
    ) {
        self.items = items
        self.isKnown = isKnown
    }
}