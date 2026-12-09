
import AnalyzerUtilities
import StdlibProperties

extension IntSharedProperties: StdlibPropertiesProtocolTimeComplexity {
    package func timeComplexity(
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch self {
        
        // init
        case .initializer1,
                .initializer2,
                .initializer3,
                .initializer4,
                .initializer5,
                .initializer6,
                .initializer7,
                .initializer8,
                .initializer9:
            return oneTimeComplexity()
        
        // static properties
        case .bitWidth,
                .isSigned,
                .max,
                .min,
                .zero:
            return oneTimeComplexity()
        case .signum:
            return oneTimeComplexity()
        
        // instance properties
        case .addingReportingOverflow,
                .dividedReportingOverflow,
                .multipliedReportingOverflow,
                .remainderReportingOverflow,
                .subtractingReportingOverflow:
            return oneTimeComplexity()

        default:
            return nil
        }
    }
}