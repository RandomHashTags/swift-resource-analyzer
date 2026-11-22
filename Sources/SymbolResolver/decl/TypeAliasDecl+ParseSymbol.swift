
import AnalyzerUtilities
import SwiftSyntax

extension TypeAliasDeclSyntax {
    func parseSymbol(
        module: String,
        typeScope: ComplexSymbolTypeScope,
        generics: Set<LiteralGenericParameter>
    ) -> ComplexSymbol {
        let selfType = typeScope.id()
        var generics = generics
        generics.formUnion(parseLiteralGenericParameters(
            selfType: selfType,
            parameterClause: genericParameterClause,
            whereClause: genericWhereClause
        ))
        return .init(
            module: module,
            typeScope: typeScope,
            name: name.text,
            genericParameters: nil,
            parameters: [],
            syntax: Syntax.init(self)
        )
    }
}