
import FoundationEssentials
import SwiftSyntax

package struct CodeBlockFrame: Sendable {
    let uuid = UUID()
    let visibility:SymbolVisibility
    let label:String

    var scope:CodeScope

    package internal(set) var complexities = [Complexity]()

    var localVariables = [LocalVariable]()

    var childFrames = [DependentReferenceFrame]()
    var siblingFrames = [DependentReferenceFrame]()
    var subFrames = [DependentReferenceFrame]()

    func timeComplexityDescription() -> (lowerBound: String, upperBound: String) {
        var lower = "max("
        var upper = "max("
        for complexity in complexities {
            lower += complexity.time.lowerBound.complexityDescription + ", "
            upper += complexity.time.upperBound.complexityDescription + ", "
        }
        if complexities.isEmpty {
            lower += "O(1)"
            upper += "O(1)"
        } else {
            lower.removeLast(2)
            upper.removeLast(2)
        }

        if !siblingFrames.isEmpty {
            lower += ", "
            upper += ", "

            var hasExternal = false
            for frame in siblingFrames {
                switch frame {
                case .local(let localFrame):
                    let localFrameTimeComplexity = localFrame.timeComplexityDescription()
                    lower += localFrameTimeComplexity.lowerBound
                    upper += localFrameTimeComplexity.upperBound
                case .external(let symbol, let label):
                    lower += symbol
                    upper += symbol
                    hasExternal = true
                }
                lower += ", "
                upper += ", "
            }
            lower.removeLast(2)
            upper.removeLast(2)
        }
        lower += ")"
        upper += ")"

        if !subFrames.isEmpty {
            lower += " * max("
            upper += " * max("

            var hasExternal = false
            for frame in subFrames {
                switch frame {
                case .local(let localFrame):
                    let localFrameTimeComplexity = localFrame.timeComplexityDescription()
                    lower += localFrameTimeComplexity.lowerBound
                    upper += localFrameTimeComplexity.upperBound
                case .external(let symbol, let label):
                    lower += symbol + ", "
                    upper += symbol + ", "
                    hasExternal = true
                }
            }

            if hasExternal {
                lower.removeLast(2)
                upper.removeLast(2)
            }

            lower += ")"
            upper += ")"
        }
        return (lower, upper)
    }
}

// MARK: sub frame
extension CodeBlockFrame {
    func subFrame(
        visibility: SymbolVisibility,
        label: String
    ) -> CodeBlockFrame {
        .init(
            visibility: visibility,
            label: label,
            scope: scope,
            localVariables: localVariables
        )
    }
}

extension CodeBlockFrame: CustomStringConvertible {
    package var description: String {
        let localVariablesDescription = localVariables.isEmpty ? "" : "\n        \(localVariables.map({ "\($0)" }).joined(separator: ",\n        "))\n    "
        let complexitiesDescription = complexities.isEmpty ? "" : "\n        \(complexities.map({ "\($0)" }).joined(separator: ",\n        "))\n    "
        let childFramesDescription = childFrames.isEmpty ? "" : "\n        \(childFrames.map({ "\($0)" }).joined(separator: ",\n        "))\n    "
        let siblingFramesDescription = siblingFrames.isEmpty ? "" : "\n        \(siblingFrames.map({ "\($0)" }).joined(separator: ",\n        "))\n    "
        let subFramesDescription = subFrames.isEmpty ? "" : "\n        \(subFrames.map({ "\($0)" }).joined(separator: ",\n        "))\n    "
        return """
        CodeBlockFrame(
            uuid: \(uuid),
            visibility: \(visibility),
            label: \(label),
            scope: \(scope),
            localVariables: [\(localVariablesDescription)],
            complexities: [\(complexitiesDescription)],
            timeComplexityDescription: \(timeComplexityDescription()),
            childFrames: [\(childFramesDescription)],
            siblingFrames: [\(siblingFramesDescription)],
            subFrames: [\(subFramesDescription)]
        )
        """
    }
}