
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
            subFrames: [\(subFramesDescription)]
        )
        """
    }
}