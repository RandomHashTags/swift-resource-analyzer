
import SwiftSyntax

extension InitializerDeclSyntax {
    func parseSymbol(
        module: String,
        typeScope: [String]
    ) -> ComplexSymbol {
        let argumentsId = self.signature.parameterClause.parameters.map({
            "\($0.firstName.text):"
        }).joined(separator: ",")
        return .init(
            module: module,
            typeScope: typeScope,
            name: "init\(self.optionalMark == nil ? "" : "?")(\(argumentsId))",
            genericParameters: nil,
            parameters: signature.parameterClause.parameters.toLocalVariables(),
            syntax: Syntax.init(self)
        )
    }
}