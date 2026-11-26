
import AnalyzerUtilities
import SwiftSyntax

extension InitializerDeclSyntax {
    func analyzeComplexity(
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        var newFrame = frame.subFrame(
            visibility: modifiers.symbolVisibility ?? frame.visibility,
            label: "initializer: \(trimmedDescription)"
        )
        let originalScope = newFrame.scope
        let generics = parseLiteralGenericParameters(
            selfType: selfType,
            parameterClause: genericParameterClause,
            whereClause: genericWhereClause
        )
        newFrame.localVariables.append(contentsOf: signature.parameterClause.parameters.toLocalVariables(selfType: selfType, generics: generics))
        if let body {
            newFrame.scope = .frameID(newFrame.uuid)
            body.statements.analyzeComplexity(analyzer: &analyzer, frame: &newFrame)
        }
        newFrame.scope = originalScope
        frame.childFrames.append(.local(newFrame))
    }
}