
import SwiftSyntax

enum DependentReferenceFrame: Sendable {
    case local(CodeBlockFrame)
    case external(symbol: String, label: String)
}