
import AnalyzerUtilities
import SwiftSyntax

extension FunctionDeclSyntax {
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

        let asyncSignature:String
        if self.signature.effectSpecifiers?.asyncSpecifier != nil {
            asyncSignature = " async"
        } else {
            asyncSignature = ""
        }

        let returnSignature:String
        if let returnType = self.signature.returnClause?.type.trimmedDescription {
            returnSignature = " -> \(returnType)"
        } else {
            returnSignature = ""
        }

        var newTypeScope = typeScope
        let isStatic = modifiers.firstIndex(where: { $0.name.text == "static" }) != nil
        if !isStatic, !newTypeScope.isEmpty {
            newTypeScope[newTypeScope.count-1] += " (value)"
        }
        return .init(
            module: module,
            typeScope: newTypeScope,
            name: "\(name.text)(\(argumentsId))\(asyncSignature)\(returnSignature)",
            genericParameters: nil,
            parameters: signature.parameterClause.parameters.toLocalVariables(selfType: selfType, generics: generics),
            syntax: Syntax(self)
        )
    }
}