
import AnalyzerUtilities
import SwiftSyntax
import SymbolResolver

extension FunctionDeclSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        var newFrame = frame.subFrame(
            visibility: modifiers.symbolVisibility ?? frame.visibility,
            label: "func decl \(name)'s body"
        )
        let generics = parseLiteralGenericParameters(
            selfType: selfType,
            parameterClause: genericParameterClause,
            whereClause: genericWhereClause
        )
        newFrame.localVariables.append(contentsOf: signature.parameterClause.parameters.toLocalVariables(selfType: selfType, generics: generics))
        if let body {
            if case let .item(parentType, parentItem, parentIsStatic) = frame.scope {
                newFrame.scope = .item(
                    type: parentType,
                    item: name.text,
                    isStatic: modifiers.contains(.init(name: .keyword(.static)))
                )
            } else if case .global = frame.scope {
                newFrame.scope = .item(
                    type: "",
                    item: name.text,
                    isStatic: modifiers.contains(.init(name: .keyword(.static)))
                )
            }
            body.statements.analyzeComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                frame: &newFrame,
                selfType: selfType
            )
            frame.childFrames.append(.external(symbol: "\(name)", label: newFrame.label))
            analyzer.frames[newFrame.uuid] = newFrame
        }
        analyzer.frames[frame.uuid] = frame
    }
}