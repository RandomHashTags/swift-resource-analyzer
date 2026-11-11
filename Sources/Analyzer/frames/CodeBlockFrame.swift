
import FoundationEssentials
import SwiftSyntax

package struct CodeBlockFrame: Sendable {
    let uuid = UUID()
    let name:String

    var scope:CodeScope

    package internal(set) var complexities = [Complexity]()

    var localVariables = [LocalVariable]()

    var dependentFrames = [DependentReferenceFrame]()
}

extension CodeBlockFrame: CustomStringConvertible {
    package var description: String {
        """
        CodeBlockFrame(
            uuid: \(uuid),
            name: \(name),
            scope: \(scope),
            localVariables: [\n        \(localVariables.map({ "\($0)" }).joined(separator: ",\n        "))\n    ],
            complexities: [\n        \(complexities.map({ "\($0)" }).joined(separator: ",\n        "))\n    ],
            dependentFrames: [\n        \(dependentFrames.map({ "\($0)" }).joined(separator: ",\n        "))\n    ]
        )
        """
    }
}