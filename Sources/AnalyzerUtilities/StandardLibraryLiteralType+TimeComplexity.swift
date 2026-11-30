
extension StandardLibraryLiteralType {
    package func timeComplexity(
        name: String,
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        //print("StandardLibraryLiteralType.\(self).timeComplexity;name=\(name);args=\(args)")
        switch self {
        case .bool:
            return bool(name: name, args: args)
        case .int,
                .int8,
                .int16,
                .int32,
                .int64,
                .int128,
                .uint16,
                .uint32,
                .uint64,
                .uint128:
            return int(name: name, args: args)

        default:
            return nil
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
        // init
        case "", "init":
            switch args {
            case "(_:)",
                    "(booleanLiteral:)":
                return one()
            default:
                return nil
            }

        // static functions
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
        
        // init
        case "", "init":
            switch args {
            case "(_:)",
                    "(bigEndian:)",
                    "(bitPattern:)",
                    "(clamping:)",
                    "(littleEndian:)",
                    "(exactly:)",
                    "(integerLiteral:)",
                    "(truncatingIfNeeded:)": 
                return one()
            default:
                return nil
            }
        
        // static functions
        case "bitWidth":
            switch args {
            case "":
                return one()
            default:
                return nil
            }

        default:
            return nil
        }
    }
}