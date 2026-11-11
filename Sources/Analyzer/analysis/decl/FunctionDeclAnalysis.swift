
import FoundationEssentials
import SwiftSyntax

extension FunctionDeclSyntax {
    func _analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        if let body {
            var scope = frame.scope
            if case let .item(parentType, parentItem, parentIsStatic) = frame.scope {
                scope = .item(
                    type: parentType,
                    item: name.text,
                    isStatic: modifiers.contains(.init(name: .keyword(.static)))
                )
            } else if case .global = frame.scope {
                scope = .item(
                    type: "",
                    item: name.text,
                    isStatic: modifiers.contains(.init(name: .keyword(.static)))
                )
            }
            var newFrame = CodeBlockFrame(
                name: "\(name) body",
                scope: scope
            )
            body.statements.analyzeComplexity(analyzer: &analyzer, frame: &newFrame)
            frame.dependentFrames.append(.external(id: body.id, name: newFrame.name))
            analyzer.frames[newFrame.uuid] = newFrame
        }
        analyzer.frames[frame.uuid] = frame
    }
}