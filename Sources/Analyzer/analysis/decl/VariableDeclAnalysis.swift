
import SwiftSyntax

extension VariableDeclSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        for binding in bindings {
            if let initalizer = binding.initializer {
                var newFrame = CodeBlockFrame(
                    name: "variable declaration: \(trimmedDescription)",
                    scope: frame.scope
                )
                initalizer.value.analyzeExprComplexity(analyzer: &analyzer, frame: &newFrame)
                frame.dependentFrames.append(.local(newFrame))
            }
        }
    }
}