
import SwiftSyntax

enum DependentReferenceFrame: Sendable {
    case local(CodeBlockFrame)
    case external(id: SyntaxIdentifier, name: String)
}