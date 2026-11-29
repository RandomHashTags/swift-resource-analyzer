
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

        let lowerBound:ComplexityBound
        var upperBound:ComplexityBound
        let symbolReference = ComplexSymbolReference.parse(symbol: symbol, expr: calledExpression)
        let symbolReferenceTypeScopeId = symbolReference.typeScope.id()
        //print("symbolReferenceTypeScopeId=\(symbolReferenceTypeScopeId)")
        if let stdLibComplexity = StandardLibraryLiteralType.parse(symbolReferenceTypeScopeId),
            case let .standardLibrary(stdLibLiteralType) = stdLibComplexity
        {
            if let (l, u) = stdLibLiteralType.timeComplexity(name: symbolReference.name, args: targetArgs) {
                (lowerBound, upperBound) = (l, u)
            } else {
                let symbolId = symbolReference.id()
                (lowerBound, upperBound) = (.missingStandardLibrary(symbolId), .missingStandardLibrary(symbolReferenceTypeScopeId))
            }
        } else {
            let symbolId = symbolReference.id()
            lowerBound = .external(symbolId)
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