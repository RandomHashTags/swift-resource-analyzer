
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
        case .staticString:
            return staticString(name: name, args: args)

        default:
            return nil
        }
    }

    func one() -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
        return (.integerLiteral(1), .integerLiteral(1))
    }
}