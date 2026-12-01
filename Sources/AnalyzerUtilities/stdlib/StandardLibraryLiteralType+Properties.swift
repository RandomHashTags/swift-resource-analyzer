
// MARK: properties
extension StandardLibraryLiteralType {
    package func properties(forFunction: String) -> (any StdlibProperties)? {
        switch self {
        case .bool:
            return BoolProperties(rawValue: forFunction)
        case .int,
                .int8,
                .int16,
                .int32,
                .int64,
                .int128,
                .uint,
                .uint8,
                .uint16,
                .uint32,
                .uint64,
                .uint128:
            return IntSharedProperties(rawValue: forFunction)
        default:
            return nil
        }
    }
}

// MARK: return type
extension StandardLibraryLiteralType {
    package func returnType(forFunction: String) -> LiteralType? {
        switch forFunction {
        case "self":
            return .standardLibrary(self)
        default:
            break
        }
        return properties(forFunction: forFunction)?.returnType(passedType: self)
    }
}

// MARK: time complexity
extension StandardLibraryLiteralType {
    package func timeComplexity(
        symbolId: String,
        name: String,
        args: String
    )  -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
        //print("StandardLibraryLiteralType.\(self).timeComplexity;name=\(name);args=\(args);symbolId=\(symbolId)")
        if let bounds = _timeComplexity(
            name: name,
            args: args
        ) {
            return bounds
        }
        return (
            .missingStandardLibrary(symbolId),
            .missingStandardLibrary(symbolId)
        )
    }
    package func _timeComplexity(
        name: String,
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        return properties(forFunction: name)?.timeComplexity(args: args)
    }
}