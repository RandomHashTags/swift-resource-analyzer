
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
            localVariables: currentScope.localVariables,
            generics: symbol.genericParameters,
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
    localVariables: [LocalVariable],
    generics: Set<LiteralGenericParameter>,
    expr: ExprSyntax,
    args: String
) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
    var targetModule = symbol.typeScope.module
    var targetTypeScope = [String]()
    __loadSymbol(
        expr: expr,
        module: &targetModule,
        typeScope: &targetTypeScope,
        localVariables: localVariables
    )

    var typeScope = "\(targetTypeScope.joined(separator: "."))\(args)"
    let targetSymbol = "\(targetModule)::\(typeScope)"
    //print("__computeExprTimeComplexity;targetSymbol=\(targetSymbol);localVariables=\(localVariables);expr=\(expr.debugDescription)")
    var lowerBound:ComplexityBound
    var upperBound:ComplexityBound
    if case let .standardLibrary(stdlibLit) = StandardLibraryLiteralType.parse(input: targetSymbol, generics: generics) {
        if targetTypeScope.first == stdlibLit.namespace {
            targetTypeScope.removeFirst()
        }
        if targetTypeScope.first == "init" {
            targetTypeScope.removeFirst()
        }
        typeScope = "\(targetTypeScope.joined(separator: "."))\(args)"
        (lowerBound, upperBound) = stdlibLit.timeComplexity(
            symbolId: typeScope,
            args: args
        )
    } else if let variable = localVariables.first(where: { $0.name == targetTypeScope.first }) {
        let variableType = variable.type.variableType(variableName: targetTypeScope.last!)
        if let variableType, case let .standardLibrary(stdlibLit) = variableType {
            // accessing a local variable is always O(1)
            (lowerBound, upperBound) = (.integerLiteral(1), .integerLiteral(1))
            /*(lowerBound, upperBound) = stdlibLit.timeComplexity(
                symbolId: targetSymbol,
                name: targetTypeScope.last == stdlibLit.namespace ? "" : targetTypeScope.last!,
                args: args
            )*/
        } else {
            lowerBound = .localVariable(targetSymbol)
            upperBound = .localVariable(targetSymbol)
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
    typeScope: inout [String],
    localVariables: [LocalVariable]
) {
    guard let expr else { return }
    //print("__loadSymbol;localVariables=\(localVariables);expr=\(expr.trimmedDescription);\(expr.debugDescription)")
    if let member = expr.memberAccessExpr {
        if member.declName.baseName.text == "Swift" {
            module = "Swift"
        }
        __loadSymbol(
            expr: member.base,
            module: &module,
            typeScope: &typeScope,
            localVariables: localVariables
        )
        if member.declName.baseName.text != "Swift" {
            if let variableRef = localVariables.first(where:{ $0.name == member.declName.baseName.text }) {
                typeScope.append(variableRef.type.namespace ?? member.declName.baseName.text)
            } else {
                typeScope.append(member.declName.baseName.text)
            }
        }
    } else if let decl = expr.declReferenceExpr {
        if let mod = decl.moduleSelector?.moduleName.text {
            module = mod
        }
        if decl.baseName.text != "Swift" {
            if let variableRef = localVariables.first(where:{ $0.name == decl.baseName.text }) {
                typeScope.append(variableRef.type.namespace ?? decl.baseName.text)
            } else {
                typeScope.append(decl.baseName.text)
            }
        }
    } else if let funcCall = expr.functionCallExpr {
        __loadSymbol(
            expr: funcCall.calledExpression,
            module: &module,
            typeScope: &typeScope,
            localVariables: localVariables
        )
        typeScope[typeScope.count-1] += "(\(funcCall.arguments.symbolId()))"
    } else if let tuple = expr.tupleExpr {
        for element in tuple.elements {
            __loadSymbol(
                expr: element.expression,
                module: &module,
                typeScope: &typeScope,
                localVariables: localVariables
            )
        }
    } else if let seq = expr.sequenceExpr {
        for element in seq.elements {
            __loadSymbol(
                expr: element,
                module: &module,
                typeScope: &typeScope,
                localVariables: localVariables
            )
        }
    } else if let binaryOp = expr.binaryOperatorExpr {
        // TODO: do something?
    } else {
        fatalError("unsupported: \(expr.debugDescription)")
    }
}

extension LabeledExprListSyntax {
    func symbolId() -> String {
        return self.map({ "\($0.label?.text ?? "_"):" }).joined(separator: ",")
    }
}