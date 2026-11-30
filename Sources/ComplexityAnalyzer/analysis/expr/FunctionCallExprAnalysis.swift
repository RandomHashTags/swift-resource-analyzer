
import AnalyzerUtilities
import SwiftSyntax
import SymbolResolver

extension FunctionCallExprSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        symbol: ComplexSymbol,
        currentScope: inout ComplexityScope
    ) -> ComplexityScope? {
        var scope = currentScope.newChild(label: "func call: \(trimmedDescription)")

        let (lowerBound, upperBound) = __computeExprTimeComplexity(
            symbol: symbol,
            expr: calledExpression,
            args: "(\(arguments.symbolId()))"
        )

        scope.time.append(.init(
            label: scope.label,
            lowerBound: lowerBound,
            upperBound: upperBound
        ))
        return scope
    }
}

// TODO: rename & move somewhere
func __computeExprTimeComplexity(
    symbol: ComplexSymbol,
    expr: ExprSyntax,
    args: String
) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
    var targetModule = symbol.typeScope.module
    var targetTypeScope = [String]()
    __loadSymbol(expr: expr, module: &targetModule, typeScope: &targetTypeScope)

    let targetSymbol = "\(targetModule)::\(targetTypeScope.joined(separator: "."))\(args)"
    //print("FunctionCallExprSyntax.analyzeComplexity;targetSymbol=\(targetSymbol);self=\(debugDescription)")
    var lowerBound:ComplexityBound
    var upperBound:ComplexityBound
    if case let .standardLibrary(stdlibLit) = StandardLibraryLiteralType.parse(targetSymbol) {
        if let bounds = stdlibLit.timeComplexity(
            name: targetTypeScope.last == stdlibLit.namespace ? "" : targetTypeScope.last!,
            args: args
        ) {
            (lowerBound, upperBound) = bounds
        } else {
            (lowerBound, upperBound) = (
                .missingStandardLibrary(targetSymbol),
                .missingStandardLibrary(targetSymbol)
            )
        }
    } else {
        lowerBound = .external(targetSymbol)
        upperBound = .external(targetSymbol)
    }
    return (lowerBound, upperBound)
}

private func __loadSymbol(
    expr: ExprSyntax?,
    module: inout String,
    typeScope: inout [String]
) {
    guard let expr else { return }
    if let member = expr.memberAccessExpr {
        if member.declName.baseName.text == "Swift" {
            module = "Swift"
        }
        __loadSymbol(expr: member.base, module: &module, typeScope: &typeScope)
        if member.declName.baseName.text != "Swift" {
            typeScope.append(member.declName.baseName.text)
        }
    } else if let decl = expr.declReferenceExpr {
        if let mod = decl.moduleSelector?.moduleName.text {
            module = mod
        }
        if decl.baseName.text != "Swift" {
            typeScope.append(decl.baseName.text)
        }
    } else if let funcCall = expr.functionCallExpr {
        __loadSymbol(expr: funcCall.calledExpression, module: &module, typeScope: &typeScope)
        typeScope[typeScope.count-1] += "(\(funcCall.arguments.symbolId()))"
    } else {
        fatalError("unsupported: \(expr.debugDescription)")
    }
}

extension LabeledExprListSyntax {
    func symbolId() -> String {
        return self.map({ "\($0.label?.text ?? "_"):" }).joined(separator: ",")
    }
}