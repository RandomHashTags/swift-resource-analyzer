
import AnalyzerUtilities
import StdlibProperties

extension BoolProperties: StdlibPropertiesProtocolTimeComplexity {
    package func timeComplexity(
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch self {
        case .initializer1, .initializer2:
            switch args {
            case "(_:)",
                    "(booleanLiteral:)":
                return oneTimeComplexity()
            default:
                return nil
            }
        case .random:
            switch args {
            case "()": return oneTimeComplexity()
            default: return nil
            }
        case .toggle:
            switch args {
            case "()": return oneTimeComplexity()
            default: return nil
            }
        }
    }
}