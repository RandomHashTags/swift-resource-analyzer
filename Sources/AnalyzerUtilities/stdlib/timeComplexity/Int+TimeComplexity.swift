
// MARK: int
extension StandardLibraryLiteralType {
    func int(
        name: String,
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch name {
        
        // init
        case "", "init":
            switch args {
            case "(_:)",
                    "(bigEndian:)",
                    "(bitPattern:)",
                    "(clamping:)",
                    "(exactly:)",
                    "(integerLiteral:)",
                    "(littleEndian:)",
                    "(truncatingIfNeeded:)":
                return one()
            default:
                return nil
            }
        
        // static properties
        case "bitWidth",
                "isSigned",
                "max",
                "min",
                "zero":
            switch args {
            case "": return one()
            default: return nil
            }
        case "signum":
            switch args {
            case "()": return one()
            default: return nil
            }
        
        // instance properties
        case "addingReportingOverflow",
                "dividedReportingOverflow",
                "multipliedReportingOverflow",
                "remainderReportingOverflow",
                "subtractingReportingOverflow":
            switch args {
            case "(_:)": return one()
            default: return nil
            }

        default:
            return nil
        }
    }
}