
import AnalyzerUtilities
import SwiftSyntax

extension InitializerDeclSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = frame.subFrame(
            visibility: modifiers.symbolVisibility ?? frame.visibility,
            label: "initializer: \(trimmedDescription)"
        )
        let originalScope = newFrame.scope
        let generics = parseLiteralGenericParameters(
            parameterClause: genericParameterClause,
            whereClause: genericWhereClause
        )
        newFrame.localVariables.append(contentsOf: signature.parameterClause.parameters.toLocalVariables(generics: generics))
        if let body {
            newFrame.scope = .frameID(newFrame.uuid)
            body.statements.analyzeComplexity(analyzer: &analyzer, frame: &newFrame)
        }
        newFrame.scope = originalScope
        frame.childFrames.append(.local(newFrame))
    }
}