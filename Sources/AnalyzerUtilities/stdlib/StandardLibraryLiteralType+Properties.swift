
// MARK: properties
extension StandardLibraryLiteralType {
    package func properties(forFunction: String) -> [any StdlibProperties?] {
        switch self {
        case .array,
                .arraySlice,
                .contiguousArray,
                .inlineArray,
                .uniqueArray:
            return [ArraySharedProperties(rawValue: forFunction)]
        case .bool:
            return [BoolProperties(rawValue: forFunction)]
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
            return [IntSharedProperties(rawValue: forFunction)]
        default:
            return []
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
        let propertiesArray = properties(forFunction: forFunction)
        for p in propertiesArray {
            if let v = p?.returnType(passedType: self) {
                return v
            }
        }
        return nil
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
        let propertiesArray = properties(forFunction: name)
        for p in propertiesArray {
            if let c = p?.timeComplexity(args: args) {
                return c
            }
        }
        return nil
    }
}