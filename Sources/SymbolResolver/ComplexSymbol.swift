
import AnalyzerUtilities
import SwiftSyntax

public struct ComplexSymbol: Sendable {
    public let module:String
    public let typeScope:ComplexSymbolTypeScope
    public let name:String
    public let genericParameters:[String]?
    public let parameters:[LocalVariable]

    public let syntax:Syntax
}

// MARK: module type id
extension ComplexSymbol {
    private func moduleTypeScope() -> String {
        var string = "\(module)::"
        if let typeId = typeScope.id() {
            string += typeId + "."
        }
        return string
    }
}

// MARK: id
extension ComplexSymbol {
    func id() -> String {
        return "\(moduleTypeScope())\(name)"
    }
}