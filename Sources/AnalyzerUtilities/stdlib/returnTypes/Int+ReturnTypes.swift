
extension StandardLibraryLiteralType {
    func intReturnType(function: String) -> LiteralType? {
        switch function {
        case "addingReportingOverflow",
                "dividedReportingOverflow",
                "multipliedReportingOverflow",
                "remainderReportingOverflow",
                "subtractingReportingOverflow":
            return .tuple([
                .labeled(label: "partialValue", .standardLibrary(self)),
                .labeled(label: "overflow", .standardLibrary(.bool))
            ])
        case "quotientAndRemainder":
            return .tuple([
                .labeled(label: "quotient", .standardLibrary(self)),
                .labeled(label: "remainder", .standardLibrary(self))
            ])
        case "advanced",
                "bigEndian",
                "byteSwapped",
                "littleEndian":
            return .standardLibrary(self)
        case "bitWidth",
                "distance",
                "hashValue",
                "leadingZeroBitCount",
                "nonzeroBitCount",
                "trailingZeroBitCount":
            return .standardLibrary(.int)
        case "description":
            return .standardLibrary(.string)
        case "isMultiple":
            return .standardLibrary(.bool)
        default:
            return nil
        }
    }
}