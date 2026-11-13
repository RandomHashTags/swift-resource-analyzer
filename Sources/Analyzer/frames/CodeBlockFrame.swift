
import FoundationEssentials
import SwiftSyntax

package struct CodeBlockFrame: Sendable {
    let uuid = UUID()
    let visibility:SymbolVisibility
    let label:String

    var scope:CodeScope

    package internal(set) var complexities = [Complexity]()

    var localVariables = [LocalVariable]()

    var subFrames = [DependentReferenceFrame]()

    func timeComplexityDescription() -> (lowerBound: String, upperBound: String) {
        var lower = "O("
        var upper = "O("
        for complexity in complexities {
            lower += complexity.time.lowerBound.complexityDescription + " + "
            upper += complexity.time.upperBound.complexityDescription + " + "
        }
        if !complexities.isEmpty {
            lower.removeLast(3)
            lower += ")"
            upper.removeLast(3)
            upper += ")"
        } else {
            lower += "1)"
            upper += "1)"
        }
        if !subFrames.isEmpty {
            lower += " * O("
            upper += " * O("

            var hasExternal = false

            for subFrame in subFrames {
                switch subFrame {
                case .local(let localSubFrame):
                    let subTimeComplexity = localSubFrame.timeComplexityDescription()
                    lower += subTimeComplexity.lowerBound
                    upper += subTimeComplexity.upperBound
                case .external(let id, let symbol, let label):
                    lower += symbol + " + "
                    upper += symbol + " + "
                    hasExternal = true
                }
            }

            if hasExternal {
                lower.removeLast(3)
                upper.removeLast(3)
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
            subFrames: [\(subFramesDescription)]
        )
        """
    }
}