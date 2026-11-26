
import SwiftSyntax
import SymbolResolver

extension StructDeclSyntax: SyntaxComplexityAnalyzerProtocol {
    func analyzeComplexity(
        symbolResolver: inout SymbolResolver,
        analyzer: inout ComplexityAnalyzer,
        frame: inout CodeBlockFrame,
        selfType: String
    ) {
        var newFrame = CodeBlockFrame(
            visibility: modifiers.symbolVisibility ?? frame.visibility,
            label: "struct decl: \(name)",
            scope: .item(type: name.text, item: "", isStatic: false)
        )
        for member in self.memberBlock.members {
            member.decl.analyzeDeclComplexity(
                symbolResolver: &symbolResolver,
                analyzer: &analyzer,
                frame: &newFrame,
                selfType: selfType
            )
        }
        analyzer.frames[newFrame.uuid] = newFrame
    }
}