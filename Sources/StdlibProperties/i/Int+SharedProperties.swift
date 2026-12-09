
import AnalyzerUtilities

package enum IntSharedProperties: String, StdlibPropertiesProtocol {
    case addingReportingOverflow     = "addingReportingOverflow(_:)"
    case advanced                    = "advanced(by:)"
    case bigEndian
    case bitWidth
    case byteSwapped
    case description
    case distance                    = "distance(to:)"
    case dividedReportingOverflow    = "dividedReportingOverflow(_:)"
    case hashValue
    case isMultiple                  = "isMultiple(of:)"
    case isSigned
    case leadingZeroBitCount
    case littleEndian
    case max
    case min
    case multipliedReportingOverflow  = "multipliedReportingOverflow(_:)"
    case nonzeroBitCount
    case quotientAndRemainder         = "quotientAndRemainder(dividingBy:)"
    case remainderReportingOverflow   = "remainderReportingOverflow(_:)"
    case signum                       = "signum()"
    case subtractingReportingOverflow = "subtractingReportingOverflow(_:)"
    case trailingZeroBitCount
    case zero

    case initializer1 = "()"
    case initializer2 = "(_:)"
    case initializer3 = "(bigEndian:)"
    case initializer4 = "(bitPattern:)"
    case initializer5 = "(clamping:)"
    case initializer6 = "(exactly:)"
    case initializer7 = "(integerLiteral:)"
    case initializer8 = "(littleEndian:)"
    case initializer9 = "(truncatingIfNeeded:)"
}

// MARK: isFunction
extension IntSharedProperties {
    package func isInitializer() -> Bool {
        switch self {
        case .initializer1,
                .initializer2,
                .initializer3,
                .initializer4,
                .initializer5,
                .initializer6,
                .initializer7,
                .initializer8,
                .initializer9:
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
                .zero:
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
        case .initializer1,
                .initializer2,
                .initializer3,
                .initializer4,
                .initializer5,
                .initializer6,
                .initializer7,
                .initializer8,
                .initializer9:
            return .standardLibrary(.void)
        case .isMultiple,
                .isSigned:
            return .standardLibrary(.bool)
        }
    }
}