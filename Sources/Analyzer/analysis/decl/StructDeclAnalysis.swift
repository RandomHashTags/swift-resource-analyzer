
import SwiftSyntax

extension StructDeclSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = CodeBlockFrame(
            name: "struct decl: \(name)",
            scope: .item(type: name.text, item: "", isStatic: false)
        )
        for member in self.memberBlock.members {
            member.decl.analyzeDeclComplexity(analyzer: &analyzer, frame: &newFrame)
        }
        frame.dependentFrames.append(.local(newFrame))
    }
}