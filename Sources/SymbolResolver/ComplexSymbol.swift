
import AnalyzerUtilities
import SwiftSyntax

public struct ComplexSymbol: Sendable {
    public package(set) var typeScope:ComplexSymbolTypeScope
    public package(set) var name:String
    public let genericParameters:Set<LiteralGenericParameter>
    public let parameters:[LocalVariable]

    public let syntax:Syntax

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
    public func id() -> String {
        let a = typeScope.id()
        return a + (a.last == ":" ? "" : ".") + name// + (parameters.isEmpty ? "" : "(\(parameters.map({ $0.name + ":" }).joined(separator: ",")))")
    }
}