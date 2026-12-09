
import AnalyzerUtilities
import ComplexityAnalyzer
import StdlibProperties
import StdlibPropertiesTimeComplexity
import Testing

@Suite
struct IntTimeComplexityTests {
    let lit = StandardLibraryLiteralType.int
}

// MARK: init
extension IntTimeComplexityTests {
    @Test
    func intInit() {
        let (expectedLower, expectedHigher) = (
            lowerBound: ComplexityBound.integerLiteral(1),
            upperBound: ComplexityBound.integerLiteral(1)
        )
        var (actualLower, actualHigher) = lit._timeComplexity(symbolId: "(_:)", args: "(_:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(symbolId: "(_:)", args: "(_:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(symbolId: "(bigEndian:)", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(symbolId: "(bitPattern:)", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(symbolId: "(clamping:)", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(symbolId: "(exactly:)", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(symbolId: "(integerLiteral:)", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(symbolId: "(littleEndian:)", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(symbolId: "(truncatingIfNeeded:)", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)
    }
}

// MARK: static properties
extension IntTimeComplexityTests {
    @Test
    func intStaticProperties() {
        let (expectedLower, expectedHigher) = (
            lowerBound: ComplexityBound.integerLiteral(1),
            upperBound: ComplexityBound.integerLiteral(1)
        )
        var (actualLower, actualHigher) = lit._timeComplexity(symbolId: "bitWidth", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(symbolId: "max", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(symbolId: "min", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(symbolId: "zero", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)
    }
}

// MARK: instance properties
extension IntTimeComplexityTests {
    @Test
    func intInstanceProperties() {
        let (expectedLower, expectedHigher) = (
            lowerBound: ComplexityBound.integerLiteral(1),
            upperBound: ComplexityBound.integerLiteral(1)
        )
        var (actualLower, actualHigher) = lit._timeComplexity(symbolId: "addingReportingOverflow(_:)", args: "(_:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(symbolId: "subtractingReportingOverflow(_:)", args: "(_:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)
    }
}