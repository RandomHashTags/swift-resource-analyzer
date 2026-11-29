
extension StandardLibraryLiteralType {
    package func timeComplexity(
        name: String,
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        //print("StandardLibraryLiteralType.\(self).timeComplexity;name=\(name);args=\(args)")
        switch self {
        case .bool: return bool(name: name, args: args)
        case .int:  return int(name: name, args: args)
        default:    return nil
        }
    }

    private func one() -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
        return (.integerLiteral(1), .integerLiteral(1))
    }
}

// MARK: bool
extension StandardLibraryLiteralType {
    func bool(
        name: String,
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch name {
        case "random":
            switch args {
            case "()":
                return one()
            default:
                return nil
            }
        default:
            return nil
        }
    }
}

// MARK: int
extension StandardLibraryLiteralType {
    func int(
        name: String,
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        switch name {
        case "":
            switch args {
            // init
            case "(_:)",
                "(truncatingIfNeeded:)": 
                    return one()
            default:
                return nil
            }
        default:
            return nil
        }
    }
}