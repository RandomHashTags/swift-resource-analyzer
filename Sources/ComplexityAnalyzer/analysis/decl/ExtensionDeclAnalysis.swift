
import SwiftSyntax

extension ExtensionDeclSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame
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
            member.decl.analyzeDeclComplexity(analyzer: &analyzer, frame: &newFrame)
        }
        frame.childFrames.append(.local(newFrame))
    }
}