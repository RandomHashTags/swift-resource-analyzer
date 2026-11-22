
import AnalyzerUtilities
import SwiftSyntax

extension InitializerDeclSyntax {
    func parseSymbol(
        module: String,
        typeScope: [String],
        generics: Set<LiteralGenericParameter>
    ) -> ComplexSymbol {
        let argumentsId = self.signature.parameterClause.parameters.map({
            "\($0.firstName.text):"
        }).joined(separator: ",")
        var generics = generics
        generics.formUnion(parseLiteralGenericParameters(
            parameterClause: genericParameterClause,
            whereClause: genericWhereClause
        ))
        return .init(
            module: module,
            typeScope: typeScope,
            name: "init\(self.optionalMark == nil ? "" : "?")(\(argumentsId))",
            genericParameters: nil,
            parameters: signature.parameterClause.parameters.toLocalVariables(generics: generics),
            syntax: Syntax.init(self)
        )
    }
}