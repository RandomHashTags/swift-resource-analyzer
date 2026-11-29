
import AnalyzerUtilities
import SymbolResolver
import SwiftSyntax

struct ComplexSymbolReference: Sendable {
    let typeScope:ComplexSymbolTypeScope
    let name:String
    let parameters:[String]?
}

extension ComplexSymbolReference {
    func id() -> String {
        var string = typeScope.id()
        if string.last != ":" {
            string += "."
        }
        string += name
        if let parameters {
            string += "()" // TODO: finish
        }
        return string
    }
}

extension ComplexSymbolReference {
    static func parse(
        symbol: ComplexSymbol,
        expr: ExprSyntax
    ) -> ComplexSymbolReference {
        var newTypeScope = ComplexSymbolTypeScope(module: symbol.typeScope.module)

        update(typeScope: &newTypeScope, expr: expr)
        var name = newTypeScope._storage.removeLast()
        var params:[String]? = nil
        if expr.declReferenceExpr != nil || expr.memberAccessExpr != nil,
            case .standardLibrary = StandardLibraryLiteralType.parse(name)
        {
            newTypeScope.append(name)
            name = "" // TODO: fix?
        } else if expr.declReferenceExpr != nil || expr.memberAccessExpr != nil {
            params = []
        }
        //print("ComplexSymbolReference;\(newTypeScope);name=\(name);\(expr.debugDescription)")
        return .init(
            typeScope: newTypeScope,
            name: name,
            parameters: params
        )
    }

    private static func update(
        typeScope: inout ComplexSymbolTypeScope,
        expr: ExprSyntax
    ) {
        if let member = expr.memberAccessExpr {
            if let base = member.base {
                update(typeScope: &typeScope, expr: base)
            }
            typeScope.append(member.declName.baseName.text)
        } else if let decl = expr.declReferenceExpr {
            if let mod = decl.moduleSelector?.moduleName.text {
                typeScope.module = mod
            }
            if decl.baseName.text == "Swift" {
                typeScope.module = "Swift"
            } else {
                if let _ = StandardLibraryLiteralType.parse(decl.baseName.text) {
                    typeScope.module = "Swift"
                }
                typeScope.append(decl.baseName.text)
            }
        } else if let decl = expr.functionCallExpr {
            update(typeScope: &typeScope, expr: decl.calledExpression)
            typeScope[typeScope.count-1] += " (value)"
        } else {
            fatalError("unsupported: \(expr.debugDescription)")
        }
    }
}