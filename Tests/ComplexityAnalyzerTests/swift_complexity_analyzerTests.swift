
@testable import ComplexityAnalyzer
import SwiftSyntax
import SwiftSyntaxMacros
import SwiftParser
import Testing

@Suite
struct AnalyzerTests {
}

// MARK: globals
extension AnalyzerTests {
    @Test
    func example() throws {
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        func simple(a: Int, b: Int) -> Int {
            return (a + b) + thingOne() * Test().thingTwo()
        }

        func thingOne() -> Int {
            true ? 6 : 7
        }

        func thingThree() -> Int {
            false || true && true ? 0 : Bool.random() ? thingOne() : Test().thingTwo()
        }
        """)
        FileAnalysis(file: sourceFile, fileName: "testExample").analyzeComplexity(analyzer: &analyzer)
        for frame in analyzer.frames {
            print(frame.value)
        }
    }
}


// MARK: struct
extension AnalyzerTests {
    @Test
    func testStruct() {
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        struct Test: Sendable {
            var _array:UniqueArray<UInt32>
            init(maximum: Int) {
                _array = .init(repeating: 0, count: maximum)
            }
        }
        """)
        FileAnalysis(file: sourceFile, fileName: "testStruct").analyzeComplexity(analyzer: &analyzer)
        for frame in analyzer.frames {
            print(frame.value)
        }
    }
}

// MARK: extension
extension AnalyzerTests {
    @Test
    func testExtension() {
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        extension Test {
            public func thingTwo() -> Int {
                420
            }
        }
        """)
        FileAnalysis(file: sourceFile, fileName: "testExtension").analyzeComplexity(analyzer: &analyzer)
        for frame in analyzer.frames {
            print(frame.value)
        }
    }
}

// MARK: defer
extension AnalyzerTests {
    @Test
    func testDefer() {
        var analyzer = ComplexityAnalyzer()
        let sourceFile = SourceFileSyntax(statements: """
        func dewieDefer() -> Int {
            var value = 0
            defer {
                value += 69
            }
            value += 8
            value *= 13
            value &= 255
            return value
        }
        """)
        FileAnalysis(file: sourceFile, fileName: "testDefer").analyzeComplexity(analyzer: &analyzer)
        for frame in analyzer.frames {
            print(frame.value)
        }
    }
}

// MARK: for
extension AnalyzerTests {
    @Test
    func testForLoop() {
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
        FileAnalysis(file: sourceFile, fileName: "testForLoop").analyzeComplexity(analyzer: &analyzer)
        for frame in analyzer.frames {
            print(frame.value)
        }
    }
}

// MARK: while
extension AnalyzerTests {
    @Test
    func testWhileLoop() {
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
        FileAnalysis(file: sourceFile, fileName: "testWhileLoop").analyzeComplexity(analyzer: &analyzer)
        for frame in analyzer.frames {
            print(frame.value)
        }
    }
}

// MARK: comments
extension AnalyzerTests {
    @Test
    func testComments() {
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
        FileAnalysis(file: sourceFile, fileName: "testComments").analyzeComplexity(analyzer: &analyzer)
        #expect(analyzer.frames.count == 2)
    }
}