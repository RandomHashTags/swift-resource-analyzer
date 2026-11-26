
import SwiftSyntax

struct AnalyzedSymbol: Sendable {
    var kind:SyntaxKind
    var syntax:Syntax

    var complexity:Complexity
}