
import FoundationEssentials
import SwiftSyntax

extension FunctionDeclSyntax {
    func _analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = frame.subFrame(name: "\(name) body")
        newFrame.localVariables.append(contentsOf: signature.parameterClause.parameters.toLocalVariables())
        if let body {
            if case let .item(parentType, parentItem, parentIsStatic) = frame.scope {
                newFrame.scope = .item(
                    type: parentType,
                    item: name.text,
                    isStatic: modifiers.contains(.init(name: .keyword(.static)))
                )
            } else if case .global = frame.scope {
                newFrame.scope = .item(
                    type: "",
                    item: name.text,
                    isStatic: modifiers.contains(.init(name: .keyword(.static)))
                )
            }
            body.statements.analyzeComplexity(analyzer: &analyzer, frame: &newFrame)
            frame.dependentFrames.append(.external(id: body.id, name: newFrame.name))
            analyzer.frames[newFrame.uuid] = newFrame
        }
        analyzer.frames[frame.uuid] = frame
    }
}