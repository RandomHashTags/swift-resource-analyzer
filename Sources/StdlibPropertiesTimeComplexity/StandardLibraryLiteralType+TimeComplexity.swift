
import AnalyzerUtilities

func oneTimeComplexity() -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
    return (.integerLiteral(1), .integerLiteral(1))
}

func unknownTimeComplexity() -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
    return (.unknown, .unknown)
}

extension StandardLibraryLiteralType {
    package func timeComplexity(
        symbolId: String,
        args: String
    )  -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
        //print("StandardLibraryLiteralType.\(self).timeComplexity;args=\(args);symbolId=\(symbolId)")
        if let bounds = _timeComplexity(
            symbolId: symbolId,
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
        symbolId: String,
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)? {
        //print("StandardLibraryLiteralType;_timeComplexity;symboldId=\(symbolId);args=\(args)")
        let propertiesArray = properties(symbolId: symbolId) as! [(any StdlibPropertiesProtocolTimeComplexity)?]
        for p in propertiesArray {
            if let c = p?.timeComplexity(args: args) {
                return c
            }
        }
        return nil
    }
}