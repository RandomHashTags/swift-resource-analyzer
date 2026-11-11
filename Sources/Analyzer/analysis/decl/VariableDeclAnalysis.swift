
import SwiftSyntax

extension VariableDeclSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        for test in attributes {
            print("VariableDeclSyntax;analyzeComplexity;test=\(test)")
        }
    }
}