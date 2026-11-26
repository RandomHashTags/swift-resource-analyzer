
import AnalyzerUtilities
import SwiftSyntax

extension ProtocolDeclSyntax {
    func parseSymbols(
        typeScope: ComplexSymbolTypeScope,
        generics: Set<LiteralGenericParameter>
    ) -> [ComplexSymbol] {
        var symbols = [ComplexSymbol]()
        symbols.append(.init(
            typeScope: typeScope,
            name: name.text,
            genericParameters: [],
            parameters: [],
            syntax: Syntax(self)
        ))

        var newTypeScope = typeScope
        newTypeScope.append(name.text)
        for member in memberBlock.members {
            symbols.append(contentsOf: member.decl.parseSymbols(
                typeScope: newTypeScope,
                generics: generics
            ))
        }
        return symbols
    }
}