
import AnalyzerUtilities

package enum IntSharedProperties: String, StdlibPropertiesProtocol {
    case addingReportingOverflow
    case advanced
    case bigEndian
    case bitWidth
    case byteSwapped
    case description
    case distance
    case dividedReportingOverflow
    case hashValue
    case isMultiple
    case isSigned
    case leadingZeroBitCount
    case littleEndian
    case max
    case min
    case multipliedReportingOverflow
    case nonzeroBitCount
    case quotientAndRemainder
    case remainderReportingOverflow
    case signum
    case subtractingReportingOverflow
    case trailingZeroBitCount
    case zero

    case initializer1 = ""
    case initializer2 = "init"
}

// MARK: isFunction
extension IntSharedProperties {
    package func isFunction() -> Bool {
        switch self {
        case .addingReportingOverflow,
                .advanced,
                .distance,
                .dividedReportingOverflow,
                .isMultiple,
                .multipliedReportingOverflow,
                .quotientAndRemainder,
                .remainderReportingOverflow,
                .signum,
                .subtractingReportingOverflow:
            return true
        default:
            return false
        }
    }

    package func isInitializer() -> Bool {
        switch self {
        case .initializer1,
                .initializer2:
            return true
        default:
            return false
        }
    }
}

// MARK: isStatic
extension IntSharedProperties {
    package func isStatic() -> Bool {
        switch self {
        case .bitWidth,
                .isSigned,
                .max,
                .min,
                .zero:
            return true
        default:
            return false
        }
    }
}

// MARK: arguments
extension IntSharedProperties {
    package func arguments(
        intType: StandardLibraryLiteralType = .int
    ) -> [LocalVariable] {
        switch self {
        case .addingReportingOverflow,
                .dividedReportingOverflow,
                .multipliedReportingOverflow,
                .subtractingReportingOverflow:
            return [.init(name: "", type: .standardLibrary(intType))]
        case .advanced:
            return [.init(name: "by", type: .standardLibrary(.int))]
        case .quotientAndRemainder,
                .remainderReportingOverflow:
            return [.init(name: "dividingBy", type: .standardLibrary(intType))]
        default:
            return []
        }
    }
}

// MARK: return type
extension IntSharedProperties {
    package func returnType(
        passedType: StandardLibraryLiteralType
    ) -> LiteralType {
        switch self {
        case .addingReportingOverflow,
                .dividedReportingOverflow,
                .multipliedReportingOverflow,
                .remainderReportingOverflow,
                .subtractingReportingOverflow:
            return .tuple([
                .labeled(label: "partialValue", .standardLibrary(passedType)),
                .labeled(label: "overflow", .standardLibrary(.bool))
            ])
        case .quotientAndRemainder:
            return .tuple([
                .labeled(label: "quotient", .standardLibrary(passedType)),
                .labeled(label: "remainder", .standardLibrary(passedType))
            ])
        case .advanced,
                .bigEndian,
                .byteSwapped,
                .littleEndian,
                .max,
                .min,
                .signum,
                .zero,
                .initializer1,
                .initializer2:
            return .standardLibrary(passedType)
        case .bitWidth,
                .distance,
                .hashValue,
                .leadingZeroBitCount,
                .nonzeroBitCount,
                .trailingZeroBitCount:
            return .standardLibrary(.int)
        case .description:
            return .standardLibrary(.string)
        case .isMultiple,
                .isSigned:
            return .standardLibrary(.bool)
        }
    }
}