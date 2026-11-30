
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

        // static properties
        case "random":
            switch args {
            case "()":
                return one()
            default:
                return nil
            }

        // instances properties
        case "toggle":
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