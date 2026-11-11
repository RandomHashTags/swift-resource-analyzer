
import SwiftSyntax

extension ExtensionDeclSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = CodeBlockFrame(
            name: "extension decl: \(extendedType.trimmedDescription)",
            scope: .item(
                type: extendedType.trimmedDescription,
                item: "",
                isStatic: false
            )
        )
        for member in memberBlock.members {
            member.decl.analyzeDeclComplexity(analyzer: &analyzer, frame: &newFrame)
        }
        frame.dependentFrames.append(.local(newFrame))
    }
}