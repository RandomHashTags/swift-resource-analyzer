
import AnalyzerUtilities

package struct TimeComplexity: Sendable {
    package let label:String
    package internal(set) var lowerBound:ComplexityBound
    package internal(set) var upperBound:ComplexityBound

    package init(
        label: String,
        lowerBound: ComplexityBound,
        upperBound: ComplexityBound
    ) {
        self.label = label
        self.lowerBound = lowerBound
        self.upperBound = upperBound
    }
}