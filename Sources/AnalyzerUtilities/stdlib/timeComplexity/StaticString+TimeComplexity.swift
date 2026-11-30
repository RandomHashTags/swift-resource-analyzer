
extension StandardLibraryLiteralType {
    func staticString(
        name: String,
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch name {
        // init
        case "", "init":
            switch args {
            case "(extendedGraphemeClusterLiteral:)",
                    "(stringLiteral:)",
                    "(unicodeScalarLiteral:)":
                return one()
            default:
                return nil
            }
        default:
            return nil
        }
    }
}