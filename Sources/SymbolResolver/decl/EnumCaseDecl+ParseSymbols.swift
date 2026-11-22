
import SwiftSyntax

extension EnumCaseDeclSyntax {
    func parseSymbols(
        module: String,
        typeScope: [String]
    ) -> [ComplexSymbol] {
        var symbols = [ComplexSymbol]()
        for element in elements {
            let argumentsId:String
            if let arguments = element.parameterClause?.parameters.map({ "\($0.firstName?.text ?? "_"):" }).joined(separator: ",") {
                argumentsId = "(\(arguments))"
            } else {
                argumentsId = ""
            }
            symbols.append(.init(
                module: module,
                typeScope: typeScope,
                name: "\(element.name.text)\(argumentsId)",
                genericParameters: nil,
                parameters: [],
                syntax: Syntax(element)
            ))
        }
        return symbols
    }
}