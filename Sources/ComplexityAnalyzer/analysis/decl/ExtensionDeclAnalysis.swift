
import SwiftSyntax
import SymbolResolver

extension ExtensionDeclSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        var newFrame = CodeBlockFrame(
            visibility: modifiers.symbolVisibility ?? frame.visibility,
            label: "extension decl: \(extendedType.trimmedDescription)",
            scope: .item(
                type: extendedType.trimmedDescription,
                item: "",
                isStatic: false
            )
        )
        for member in memberBlock.members {
            member.decl.analyzeDeclComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                frame: &newFrame,
                selfType: selfType
            )
        }
        frame.childFrames.append(.local(newFrame))
    }
}