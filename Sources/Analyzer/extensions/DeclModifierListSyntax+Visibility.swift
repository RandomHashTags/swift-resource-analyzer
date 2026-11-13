
import SwiftSyntax

extension DeclModifierListSyntax {
    var symbolVisibility: SymbolVisibility? {
        for mod in self {
            switch mod.name.text {
            case "public": return .public
            case "private": return .private
            case "internal": return .internal
            case "package": return .package
            case "fileprivate": return .fileprivate
            default: break
            }
        }
        return nil
    }
}