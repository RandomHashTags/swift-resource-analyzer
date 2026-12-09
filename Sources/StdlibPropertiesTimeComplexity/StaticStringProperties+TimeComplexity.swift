
import AnalyzerUtilities
import StdlibProperties

extension StaticStringProperties: StdlibPropertiesProtocolTimeComplexity {
    package func timeComplexity(
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch self {
        case .initializer1:
            switch args {
            case "(extendedGraphemeClusterLiteral:)",
                    "(stringLiteral:)",
                    "(unicodeScalarLiteral:)":
                return oneTimeComplexity()
            default:
                return nil
            }
        default:
            return nil
        }
    }
}