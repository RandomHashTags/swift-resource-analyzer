
import AnalyzerUtilities
import SwiftSyntax

extension InitializerDeclSyntax {
    func parseSymbol(
        module: String,
        typeScope: ComplexSymbolTypeScope,
        generics: Set<LiteralGenericParameter>
    ) -> ComplexSymbol {
        let selfType = typeScope.id()
        let argumentsId = self.signature.parameterClause.parameters.map({
            "\($0.firstName.text):"
        }).joined(separator: ",")
        var generics = generics
        generics.formUnion(parseLiteralGenericParameters(
            selfType: selfType,
            parameterClause: genericParameterClause,
            whereClause: genericWhereClause
        ))
        return .init(
            module: module,
            typeScope: typeScope,
            name: "init\(self.optionalMark == nil ? "" : "?")(\(argumentsId))",
            genericParameters: nil,
            parameters: signature.parameterClause.parameters.toLocalVariables(selfType: selfType, generics: generics),
            syntax: Syntax.init(self)
        )
    }
}