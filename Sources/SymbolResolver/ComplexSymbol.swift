
import AnalyzerUtilities
import SwiftSyntax

public struct ComplexSymbol: Sendable {
    public let module:String
    public let typeScope:[String]
    public let name:String
    public let genericParameters:[String]?
    public let parameters:[LocalVariable]

    public let syntax:Syntax
}

// MARK: module type id
extension ComplexSymbol {
    private func moduleTypeScope() -> String {
        var string = "\(module)::"
        for t in typeScope {
            string += "\(t)."
        }
        return "\(string)"
    }
}

// MARK: type id
extension ComplexSymbol {
    func typeId() -> String {
        var string = moduleTypeScope()
        if !typeScope.isEmpty {
            string.removeLast()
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