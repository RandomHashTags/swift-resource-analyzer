
import FoundationEssentials

package struct TimeComplexity: Sendable {
    package let label:String
    package internal(set) var lowerBound:ComplexityBound
    package internal(set) var upperBound:ComplexityBound

    package internal(set) var items:[UUID:TimeComplexity]

    init(
        label: String,
        lowerBound: ComplexityBound = .unknown,
        upperBound: ComplexityBound = .unknown,
        items: [UUID:TimeComplexity] = [:]
    ) {
        self.label = label
        self.lowerBound = lowerBound
        self.upperBound = upperBound
        self.items = items
    }
}