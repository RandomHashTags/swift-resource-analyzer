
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
        var (actualLower, actualHigher) = lit._timeComplexity(name: "", args: "(_:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(name: "init", args: "(_:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(name: "", args: "(bigEndian:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(name: "", args: "(bitPattern:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(name: "init", args: "(clamping:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(name: "", args: "(exactly:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(name: "", args: "(integerLiteral:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(name: "init", args: "(littleEndian:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(name: "", args: "(truncatingIfNeeded:)") ?? (nil, nil)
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
        var (actualLower, actualHigher) = lit._timeComplexity(name: "bitWidth", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(name: "max", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(name: "min", args: "") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(name: "zero", args: "") ?? (nil, nil)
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
        var (actualLower, actualHigher) = lit._timeComplexity(name: "addingReportingOverflow", args: "(_:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)

        (actualLower, actualHigher) = lit._timeComplexity(name: "subtractingReportingOverflow", args: "(_:)") ?? (nil, nil)
        #expect(expectedLower == actualLower)
        #expect(expectedHigher == actualHigher)
    }
}