
import AnalyzerUtilities
@testable import ComplexityAnalyzer
import SwiftSyntax
import SwiftSyntaxMacros
import SwiftParser
import SymbolResolver
import Testing

@Suite
struct AnalyzerTests {
    let module = "ComplexityAnalyzerTests"
}

// MARK: globals
extension AnalyzerTests {
    @Test
    func globals() throws {
        var symbolResolver = SymbolResolver()
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        func thingOne() -> Int {
            Bool(true) ? 6 : Int.init(7) * Int.bitWidth
        }

        func thingTwo() -> Int {
            Swift::Int(999) + Swift.Int(truncatingIfNeeded: Int.max)
        }

        func thingThree() -> Int {
            Bool.init(booleanLiteral: false) || true && true ? Int.min : Bool.random() ? thingOne() : thingTwo()
        }
        """)
        let scopes = FileAnalysis(file: sourceFile, fileName: "globals").analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            module: module
        )
        try #require(scopes.count == 3)
        var (lower, upper) = (ComplexityBound.unknown, ComplexityBound.unknown)

        (lower, upper) = scopes[0].simplifiedTimeComplexity() // thingOne
        #expect(lower == .integerLiteral(1))
        #expect(upper == .integerLiteral(1))

        (lower, upper) = scopes[1].simplifiedTimeComplexity() // thingTwo
        #expect(lower == .integerLiteral(1))
        #expect(upper == .integerLiteral(1))

        var lowerBounds = [ComplexityBound]()
        var upperBounds = [ComplexityBound]()

        for time in scopes[2].time { // thingThree
            lowerBounds.append(time.lowerBound)
            upperBounds.append(time.upperBound)
        }
        #expect(lowerBounds == [
            .integerLiteral(1), // Bool.init(booleanLiteral: false)
            .integerLiteral(1), // ||
            .integerLiteral(1), // true
            .integerLiteral(1), // &&
            .integerLiteral(1), // true
            .integerLiteral(1), // Int.min
            .integerLiteral(1), // Bool.random()
            .external("\(module)::thingOne()"),
            .external("\(module)::thingTwo()")
        ])
        #expect(upperBounds == [
            .integerLiteral(1), // Bool.init(booleanLiteral: false)
            .integerLiteral(1), // ||
            .integerLiteral(1), // true
            .integerLiteral(1), // &&
            .integerLiteral(1), // true
            .integerLiteral(1), // Int.min
            .integerLiteral(1), // Bool.random()
            .external("\(module)::thingOne()"),
            .external("\(module)::thingTwo()")
        ])
        (lower, upper) = scopes[2].simplifiedTimeComplexity() // thingThree
        #expect(lower == .maximum([
            .external("\(module)::thingOne()"),
            .external("\(module)::thingTwo()")
        ]))
        #expect(upper == .maximum([
            .external("\(module)::thingOne()"),
            .external("\(module)::thingTwo()")
        ]))
    }

    @Test
    func globalFunctionWithParameters() throws {
        var symbolResolver = SymbolResolver()
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        func simple(a: Int, b: Int) -> Int {
            return (a + b) + thingOne() * Test(bruh: 6).thingTwo()
        }
        """)
        let scopes = FileAnalysis(file: sourceFile, fileName: "testExample").analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            module: module
        )
        try #require(scopes.count == 1)
        var (lower, upper) = (ComplexityBound.unknown, ComplexityBound.unknown)

        (lower, upper) = scopes[0].simplifiedTimeComplexity()
        #expect(lower == .maximum([
            .external("\(module)::thingOne()"),
            .external("\(module)::Test(bruh:).thingTwo()")
        ]))
        #expect(upper == .maximum([
            .external("\(module)::thingOne()"),
            .external("\(module)::Test(bruh:).thingTwo()")
        ]))
    }
}

// MARK: instance properties
extension AnalyzerTests {
    @Test
    func instanceProperties() throws {
        var symbolResolver = SymbolResolver()
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        func thingTwo() -> Int {
            var value = (Swift::Int(999) + Swift.Int(truncatingIfNeeded: Int.max)).subtractingReportingOverflow(1)
            return value.overflow ? value.partialValue : value
        }
        """)
        let scopes = FileAnalysis(file: sourceFile, fileName: "instanceProperties").analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            module: module
        )
        try #require(scopes.count == 1)
        var (lower, upper) = (ComplexityBound.unknown, ComplexityBound.unknown)

        (lower, upper) = scopes[0].simplifiedTimeComplexity()
        #expect(lower == .integerLiteral(1))
        #expect(upper == .integerLiteral(1))
    }
}


// MARK: struct
extension AnalyzerTests {
    @Test
    func testStruct() {
        var symbolResolver = SymbolResolver()
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        struct Test: Sendable {
            var _array:UniqueArray<UInt32>
            init(maximum: Int) {
                _array = .init(repeating: 0, count: maximum)
            }
        }
        """)
        let scopes = FileAnalysis(file: sourceFile, fileName: "testStruct").analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            module: module
        )
        for scope in scopes {
            print(scope)
        }
    }
}

// MARK: extension
extension AnalyzerTests {
    @Test
    func testExtension() {
        var symbolResolver = SymbolResolver()
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        extension Test {
            public func thingTwo() -> Int {
                420
            }
        }
        """)
        let scopes = FileAnalysis(file: sourceFile, fileName: "testExtension").analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            module: module
        )
        for scope: ComplexityScope in scopes {
            print(scope)
        }
    }
}

// MARK: defer
extension AnalyzerTests {
    @Test
    func testDefer() {
        var symbolResolver = SymbolResolver()
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        func dewieDefer() -> Int {
            var value = 0, value2 = 1
            defer {
                value += 69
            }
            value += 8
            value *= 13
            value &= 255
            return value
        }
        """)
        let scopes = FileAnalysis(file: sourceFile, fileName: "testDefer").analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            module: module
        )
        for scope in scopes {
            print(scope)
        }
    }
}

// MARK: for
extension AnalyzerTests {
    @Test
    func testForLoop() {
        var symbolResolver = SymbolResolver()
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        func thingTwo(one: Int, two: Int, three: [Int]) -> Int {
            var item = 0
            for i in 0..<5 {
                item += 5
            }
            for j in three {
                item += j
            }
            return one + item + two
        }
        """)
        let scopes = FileAnalysis(file: sourceFile, fileName: "testForLoop").analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            module: module
        )
        for scope in scopes {
            print(scope)
        }
    }
}

// MARK: while
extension AnalyzerTests {
    @Test
    func testWhileLoop() {
        var symbolResolver = SymbolResolver()
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        func whileIOughta() -> Int {
            var i = 0
            while i < 10 || i == nil {
                i += 1
            }
            while i != 0 {
                i -= 1
            }
            while true {
                i += 1
            }
            return i
        }
        """)
        let scopes = FileAnalysis(file: sourceFile, fileName: "testWhileLoop").analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            module: module
        )
        for scope in scopes {
            print(scope)
        }
    }
}

// MARK: comments
extension AnalyzerTests {
    @Test
    func testComments() {
        var symbolResolver = SymbolResolver()
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        func who() -> Bool {
            var _let = 0
            // the dogs out
            /*
            WHO WHO WHO WHO
            */
            return true
        }
        """)
        let scopes = FileAnalysis(file: sourceFile, fileName: "testComments").analyzeComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            module: module
        )
        for scope in scopes {
            print(scope)
        }
    }
}