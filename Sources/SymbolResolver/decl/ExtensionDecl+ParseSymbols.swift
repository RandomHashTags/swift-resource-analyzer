
import AnalyzerUtilities
import SwiftSyntax

extension ExtensionDeclSyntax {
    func parseSymbols(
        typeScope: ComplexSymbolTypeScope,
        generics: Set<LiteralGenericParameter>
    ) -> [ComplexSymbol] {
        var symbols = [ComplexSymbol]()
        var newTypeScope = typeScope
        newTypeScope.append(self.extendedType.trimmedDescription)
        for member in memberBlock.members {
            symbols.append(contentsOf: member.decl.parseSymbols(
                typeScope: newTypeScope,
                generics: generics
            ))
        }
        return symbols
    }
}