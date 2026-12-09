
import AnalyzerUtilities
import ComplexityAnalyzer
import StdlibProperties
import StdlibPropertiesTimeComplexity
import Testing

@Suite
struct ArrayTimeComplexityTests {
    let lit = StandardLibraryLiteralType.array(.standardLibrary(.int))
}

// MARK: instance properties
extension ArrayTimeComplexityTests {
    @Test
    func arrayInstanceProperties() {
        let (expectedLower, expectedHigher) = (
            lowerBound: ComplexityBound.integerLiteral(1),
            upperBound: ComplexityBound.integerLiteral(1)
        )
        for shared in ArraySharedProperties.allCases {
            let (actualLower, actualHigher) = lit._timeComplexity(symbolId: shared.rawValue, args: "") ?? (nil, nil)
            #expect(expectedLower == actualLower)
            #expect(expectedHigher == actualHigher)
        }
    }
}