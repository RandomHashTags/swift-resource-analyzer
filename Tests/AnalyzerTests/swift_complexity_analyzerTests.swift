
@testable import Analyzer
import SwiftSyntax
import SwiftSyntaxMacros
import SwiftParser
import Testing

@Test
func example() throws {
    var analyzer = Analyzer()
    let sourceFile = SourceFileSyntax(statements: """
    func simple(a: Int, b: Int) -> Int {
        return (a + b) + thingOne() * Test().thingTwo()
    }

    func thingOne() -> Int {
        9
    }

    struct Test: Sendable {
        var _array:UniqueArray<UInt32>
        init(maximum: Int) {
            _array = .init(repeating: 0, count: maximum)
        }
    }
    extension Test {
        func thingTwo() -> Int {
            420
        }
    }
    """)
    FileAnalysis(file: sourceFile, fileName: "randomFile").analyzeComplexity(analyzer: &analyzer)
    for frame in analyzer.frames {
        print(frame.value)
    }
}

@Test
func testForLoop() {
    var analyzer = Analyzer()
    let sourceFile = SourceFileSyntax(statements: """
    func thingTwo(one: Int, two: Int) -> Int {
        var item = 0
        for i in 0..<5 {
            item += 5
        }
        return one + item + two
    }
    """)
    FileAnalysis(file: sourceFile, fileName: "testForLoop").analyzeComplexity(analyzer: &analyzer)
    for frame in analyzer.frames {
        print(frame.value)
    }
}