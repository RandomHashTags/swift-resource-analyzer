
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
        if let c = calledExpression.analyzeExprComplexity(
            symbolResolver: &symbolResolver,
            analyzer: &analyzer,
            symbol: symbol,
            currentScope: &scope
        ) {
            scope.children.append(c)
        }
        currentScope.children.append(scope)

        //print("FunctionCallExprSyntax;symbol=\(symbol)")

        let targetArgs = "(\(arguments.map({ ($0.label?.text ?? "_") + ":" }).joined(separator: ",")))"

        var targetSymbol = symbol
        var lowerBound:ComplexityBound! = nil
        var upperBound:ComplexityBound! = nil
        if let member = calledExpression.memberAccessExpr {
            if let base = member.base?.functionCallExpr?.calledExpression.declReferenceExpr {
                update(
                    args: targetArgs,
                    literalType: base.baseName.text.literalType,
                    symbol: &targetSymbol,
                    lowerBound: &lowerBound,
                    upperBound: &upperBound
                )
            } else if let base = member.base?.declReferenceExpr {
                update(
                    args: targetArgs,
                    literalType: base.baseName.text.literalType,
                    symbol: &targetSymbol,
                    lowerBound: &lowerBound,
                    upperBound: &upperBound
                )
            } else {
                fatalError("unsupported: \(member.debugDescription)")
            }
        } else if let decl = calledExpression.declReferenceExpr {
            if decl.moduleSelector?.moduleName.text == "Swift" {
                update(
                    args: targetArgs,
                    literalType: decl.baseName.text.literalType,
                    symbol: &targetSymbol,
                    lowerBound: &lowerBound,
                    upperBound: &upperBound
                )
            } else {
                let reference = ComplexSymbolReference.parse(symbol: symbol, expr: calledExpression)
            }
        } else {
            fatalError("unsupported: \(calledExpression.debugDescription)")
        }
        var symbolId = targetSymbol.typeScope.id()
        symbolId += (symbolId.last == ":" ? "" : ".") + trimmedDescription
        if lowerBound == nil {
            lowerBound = .external(symbolId)
        }
        if upperBound == nil {
            upperBound = .external(symbolId)
        }

        currentScope.time.append(.init(
            label: scope.label,
            lowerBound: lowerBound,
            upperBound: upperBound
        ))
        return scope
    }
}

// MARK: update
private func update(
    args: String,
    literalType: LiteralType,
    symbol: inout ComplexSymbol,
    lowerBound: inout ComplexityBound?,
    upperBound: inout ComplexityBound?
) {
    switch literalType {
    case .external:
        break
    case .standardLibrary(let type):
        symbol.typeScope.module = "Swift"
        (lowerBound, upperBound) = type.timeComplexity(args: args)
    default:
        break
    }
}