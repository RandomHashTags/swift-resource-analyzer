
import AnalyzerUtilities
import SwiftSyntax

struct ComplexityScope: Sendable {
    let label:String
    var localVariables:[LocalVariable]
    var time:[TimeComplexity]

    var children:[ComplexityScope]

    init(
        label: String,
        localVariables: [LocalVariable] = [],
        time: [TimeComplexity] = [],
        children: [ComplexityScope] = []
    ) {
        self.label = label
        self.localVariables = localVariables
        self.time = time
        self.children = children
    }
}

// MARK: child
extension ComplexityScope {
    func newChild(label: String) -> ComplexityScope {
        .init(
            label: label,
            localVariables: localVariables
        )
    }
}

// MARK: CustomStringConvertible
extension ComplexityScope: CustomStringConvertible {
    public var description: String {
        let localVariablesDescription = localVariables.isEmpty ? "" : "localVariables: [\(localVariables.map({ $0.name }).joined(separator: ", "))],\n"
        let timeDescription = time.isEmpty ? "" : "time: [\n\(time.map({ "\($0)" }).joined(separator: "\n"))\n],\n"
        let childrenDescription = children.isEmpty ? "" : "children: [\n\(children.map({ "\($0)" }).joined(separator: "\n"))\n]"
        return """
        ComplexityScope(
            label: \(label),
            \(localVariablesDescription)\(timeDescription)\(childrenDescription)
        )
        """
    }
}