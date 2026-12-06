
import AnalyzerUtilities
import SymbolResolver
import SwiftSyntax

struct ComplexSymbolReference: Sendable {
    let typeScope:ComplexSymbolTypeScope
    let parameters:[String]
}

extension ComplexSymbolReference {
    func id() -> String {
        var string = typeScope.id()
        string += "()" // TODO: finish
        return string
    }
}

extension ComplexSymbolReference {
    static func parse(
        module: String,
        expr: ExprSyntax
    ) -> ComplexSymbolReference {
        var newTypeScope = ComplexSymbolTypeScope(
            module: module
        )

        var params:[String]? = update(
            typeScope: &newTypeScope,
            generics: [], // TODO: fix?
            expr: expr
        )
        //print("ComplexSymbolReference.parse;\(newTypeScope);params=\(params);\(expr.debugDescription)")
        return .init(
            typeScope: newTypeScope,
            parameters: params ?? []
        )
    }

    private static func update(
        typeScope: inout ComplexSymbolTypeScope,
        generics: Set<LiteralGenericParameter>,
        expr: ExprSyntax
    ) -> [String]? {
        if let member = expr.memberAccessExpr {
            if let base = member.base {
                _ = update(
                    typeScope: &typeScope,
                    generics: generics,
                    expr: base
                )
            }
            typeScope.append(member.declName.baseName.text)
            return nil
        } else if let decl = expr.declReferenceExpr {
            if let mod = decl.moduleSelector?.moduleName.text {
                typeScope.module = mod
            }
            if decl.baseName.text == "Swift" {
                typeScope.module = "Swift"
            } else {
                if let _ = StandardLibraryLiteralType.parse(
                    input: decl.baseName.text, 
                    generics: generics
                ) {
                    typeScope.module = "Swift"
                }
                typeScope.append(decl.baseName.text)
            }
            return nil
        } else if let decl = expr.functionCallExpr {
            _ = update(
                typeScope: &typeScope,
                generics: generics,
                expr: decl.calledExpression
            )
            return decl.arguments.map({ "\($0.label?.text ?? "_"):" })
        } else if let tuple = expr.tupleExpr {
            for element in tuple.elements {
                _ = update(
                    typeScope: &typeScope,
                    generics: generics,
                    expr: element.expression
                )
            }
            return nil
        } else if let seq = expr.sequenceExpr {
            for element in seq.elements {
                _ = update(
                    typeScope: &typeScope,
                    generics: generics,
                    expr: element
                )
            }
            return nil
        } else if let binaryOp = expr.binaryOperatorExpr {
            return nil
        } else {
            fatalError("unsupported: \(expr.debugDescription)")
        }
    }
}