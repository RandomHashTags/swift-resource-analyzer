
import SwiftSyntax

extension StructDeclSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = CodeBlockFrame(
            visibility: modifiers.symbolVisibility ?? frame.visibility,
            label: "struct decl: \(name)",
            scope: .item(type: name.text, item: "", isStatic: false)
        )
        for member in self.memberBlock.members {
            member.decl.analyzeDeclComplexity(analyzer: &analyzer, frame: &newFrame)
        }
        analyzer.frames[newFrame.uuid] = newFrame
    }
}