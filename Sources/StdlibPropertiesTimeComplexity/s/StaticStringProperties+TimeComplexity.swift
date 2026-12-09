
import AnalyzerUtilities
import StdlibProperties

extension StaticStringProperties: StdlibPropertiesProtocolTimeComplexity {
    package func timeComplexity(
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch self {
        case .initializer1,
                .initializer2,
                .initializer3,
                .initializer4,
                .initializer5:
            return oneTimeComplexity()
        default:
            return nil
        }
    }
}