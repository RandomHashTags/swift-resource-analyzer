
import AnalyzerUtilities
import SwiftSyntax

extension AssociatedTypeDeclSyntax {
    func parseSymbol(
        typeScope: ComplexSymbolTypeScope,
        generics: Set<LiteralGenericParameter>
    ) -> ComplexSymbol {
        let selfType = typeScope.id()
        var generics = generics
        generics.formUnion(parseLiteralGenericParameters(
            selfType: selfType,
            parameterClause: nil,
            whereClause: genericWhereClause
        ))
        return .init(
            typeScope: typeScope,
            name: name.text,
            genericParameters: [],
            parameters: [],
            syntax: Syntax.init(self)
        )
    }
}