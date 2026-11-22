
import AnalyzerUtilities
import SwiftSyntax

extension ProtocolDeclSyntax {
    func parseSymbols(
        module: String,
        typeScope: ComplexSymbolTypeScope,
        generics: Set<LiteralGenericParameter>
    ) -> [ComplexSymbol] {
        var symbols = [ComplexSymbol]()
        symbols.append(.init(
            module: module,
            typeScope: typeScope,
            name: name.text,
            genericParameters: nil,
            parameters: [],
            syntax: Syntax(self)
        ))

        var newTypeScope = typeScope
        newTypeScope.append(name.text)
        for member in memberBlock.members {
            symbols.append(contentsOf: member.decl.parseSymbols(
                module: module,
                typeScope: newTypeScope,
                generics: generics
            ))
        }
        return symbols
    }
}