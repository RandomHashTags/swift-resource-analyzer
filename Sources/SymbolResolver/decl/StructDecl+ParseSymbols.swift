
import SwiftSyntax

extension StructDeclSyntax {
    func parseSymbols(
        module: String,
        typeScope: [String]
    ) -> [ComplexSymbol] {
        var symbols = [ComplexSymbol]()
        var newTypeScope = typeScope
        newTypeScope.append(name.text)
        for member in memberBlock.members {
            symbols.append(contentsOf: member.decl.parseSymbols(module: module, typeScope: newTypeScope))
        }
        return symbols
    }
}