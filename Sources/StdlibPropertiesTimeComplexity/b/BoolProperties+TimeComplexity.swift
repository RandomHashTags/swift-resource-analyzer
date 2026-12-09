
import AnalyzerUtilities
import StdlibProperties

extension BoolProperties: StdlibPropertiesProtocolTimeComplexity {
    package func timeComplexity(
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch self {
        case .initializer1,
                .initializer2,
                .initializer3,
                .initializer4:
            return oneTimeComplexity()
        case .random:
            return oneTimeComplexity()
        case .randomUsing:
            return unknownTimeComplexity()
        case .toggle:
            return oneTimeComplexity()
        }
    }
}