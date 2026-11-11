
import FoundationEssentials
import SwiftSyntax

extension FunctionDeclSyntax {
    package func analyzeComplexity(
        analyzer: inout Analyzer
    ) {
        var frame = CodeBlockFrame(
            id: id,
            name: "\(name)"
        )
        if let body {
            body.statements.analyzeComplexity(analyzer: &analyzer, frame: &frame)
        }
        analyzer.frames[frame.uuid] = frame
    }
}

extension FunctionDeclSyntax {
    func _analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        if let body {
            var newFrame = CodeBlockFrame(id: body.id, name: "\(name) body")
            body.statements.analyzeComplexity(analyzer: &analyzer, frame: &newFrame)
            analyzer.frames[newFrame.uuid] = newFrame
        }
        analyzer.frames[frame.uuid] = frame
    }
}