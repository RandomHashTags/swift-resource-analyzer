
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
        return (a + b) + thingOne() * thingOne()
    }

    func thingOne() -> Int {
        9
    }

    func thingTwo() -> Int {
        var item = 0
        for i in 0..<5 {
            item += 5
        }
        return item
    }
    """)
    FileAnalysis(file: sourceFile, fileName: "randomFile").analyzeComplexity(analyzer: &analyzer)
    for frame in analyzer.frames {
        print(frame.value)
    }
}
