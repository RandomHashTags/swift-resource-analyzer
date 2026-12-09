
import AnalyzerUtilities

func oneTimeComplexity() -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
    return (.integerLiteral(1), .integerLiteral(1))
}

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
        let propertiesArray = properties(forFunction: name) as! [(any StdlibPropertiesProtocolTimeComplexity)?]
        for p in propertiesArray {
            if let c = p?.timeComplexity(args: args) {
                return c
            }
        }
        return nil
    }
}