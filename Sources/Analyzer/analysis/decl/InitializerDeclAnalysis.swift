
import SwiftSyntax

extension InitializerDeclSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = frame.subFrame(name: "initializer: \(trimmedDescription)")
        newFrame.localVariables.append(contentsOf: signature.parameterClause.parameters.toLocalVariables())
        if let body {
            body.statements.analyzeComplexity(analyzer: &analyzer, frame: &newFrame)
        }
        frame.dependentFrames.append(.local(newFrame))
    }
}