
import AnalyzerUtilities
import SwiftSyntax

extension VariableDeclSyntax {
    func parseSymbol(
        module: String,
        typeScope: ComplexSymbolTypeScope,
        generics: Set<LiteralGenericParameter>
    ) -> ComplexSymbol {
        var variableName = ""
        for binding in bindings {
            if let variableIdentifier = binding.pattern.as(IdentifierPatternSyntax.self) {
                variableName = variableIdentifier.identifier.text
            } else {
                fatalError("unsupported: \(debugDescription)")
            }
        }
        guard !variableName.isEmpty else {
            fatalError("unsupported: \(debugDescription)")
        }

        var newTypeScope = typeScope
        let isStatic = modifiers.firstIndex(where: { $0.name.text == "static" }) != nil
        if !isStatic, !newTypeScope.isEmpty {
            newTypeScope[newTypeScope.count-1] += " (value)"
        }
        return .init(
            module: module,
            typeScope: newTypeScope,
            name: variableName,
            genericParameters: nil,
            parameters: [],
            syntax: Syntax(self)
        )
    }
}