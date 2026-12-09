
import AnalyzerUtilities
import StdlibProperties

extension IntSharedProperties: StdlibPropertiesProtocolTimeComplexity {
    package func timeComplexity(
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch self {
        
        // init
        case .initializer1, .initializer2:
            switch args {
            case "(_:)",
                    "(bigEndian:)",
                    "(bitPattern:)",
                    "(clamping:)",
                    "(exactly:)",
                    "(integerLiteral:)",
                    "(littleEndian:)",
                    "(truncatingIfNeeded:)":
                return oneTimeComplexity()
            default:
                return nil
            }
        
        // static properties
        case .bitWidth,
                .isSigned,
                .max,
                .min,
                .zero:
            switch args {
            case "": return oneTimeComplexity()
            default: return nil
            }
        case .signum:
            switch args {
            case "()": return oneTimeComplexity()
            default: return nil
            }
        
        // instance properties
        case .addingReportingOverflow,
                .dividedReportingOverflow,
                .multipliedReportingOverflow,
                .remainderReportingOverflow,
                .subtractingReportingOverflow:
            switch args {
            case "(_:)": return oneTimeComplexity()
            default: return nil
            }

        default:
            return nil
        }
    }
}