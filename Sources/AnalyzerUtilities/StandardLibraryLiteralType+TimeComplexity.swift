
extension StandardLibraryLiteralType {
    package func timeComplexity(args: String) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
        //print("StandardLibraryLiteralType.\(self).timeComplexity;args=\(args)")
        switch self {
        case .bool: return bool(args: args)
        case .int:  return int(args: args)
        default:    return unknown()
        }
    }

    private func one() -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
        return (.integerLiteral(1), .integerLiteral(1))
    }
    private func unknown() -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
        return (.unknown, .unknown)
    }
}

// MARK: bool
extension StandardLibraryLiteralType {
    func bool(args: String) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
        switch args {
        case "random":
            return one()
        default:
            return unknown()
        }
    }
}

// MARK: int
extension StandardLibraryLiteralType {
    func int(args: String) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
        switch args {

        // init
        case "(_:)",
                "(truncatingIfNeeded:)": 
            return one()
        default:
            return unknown()
        }
    }
}