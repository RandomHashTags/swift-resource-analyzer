
import FoundationEssentials

package struct TimeComplexity: Sendable {
    package let label:String
    package internal(set) var lowerBound:ComplexityBound
    package internal(set) var upperBound:ComplexityBound

    init(
        label: String,
        lowerBound: ComplexityBound = .unknown,
        upperBound: ComplexityBound = .unknown
    ) {
        self.label = label
        self.lowerBound = lowerBound
        self.upperBound = upperBound
    }
}