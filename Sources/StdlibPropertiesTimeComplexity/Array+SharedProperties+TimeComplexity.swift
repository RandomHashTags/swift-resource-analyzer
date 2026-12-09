
import AnalyzerUtilities
import StdlibProperties

extension ArraySharedProperties: StdlibPropertiesProtocolTimeComplexity {
    package func timeComplexity(
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch self {
        case .count,
                .endIndex,
                .indices,
                .isEmpty,
                .mutableSpan,
                .span,
                .startIndex,
                .underestimatedCount:
            switch args {
                case "": return oneTimeComplexity()
                default: return nil
            }
        }
    }
}