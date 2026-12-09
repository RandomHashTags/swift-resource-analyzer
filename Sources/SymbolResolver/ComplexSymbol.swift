
import AnalyzerUtilities
import SwiftSyntax

package struct ComplexSymbol: Sendable {
    package var typeScope:ComplexSymbolTypeScope
    package var name:String
    package let genericParameters:Set<LiteralGenericParameter>
    package let parameters:[LocalVariable]

    package let syntax:Syntax

    package init(
        typeScope: ComplexSymbolTypeScope,
        name: String,
        genericParameters: Set<LiteralGenericParameter>,
        parameters: [LocalVariable],
        syntax: Syntax
    ) {
        self.typeScope = typeScope
        self.name = name
        self.genericParameters = genericParameters
        self.parameters = parameters
        self.syntax = syntax
    }
}

// MARK: id
extension ComplexSymbol {
    package func id() -> String {
        let a = typeScope.id()
        return a + (a.last == ":" ? "" : ".") + name// + (parameters.isEmpty ? "" : "(\(parameters.map({ $0.name + ":" }).joined(separator: ",")))")
    }
}