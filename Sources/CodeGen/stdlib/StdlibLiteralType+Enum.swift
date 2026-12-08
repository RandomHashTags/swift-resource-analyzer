
func enumString(preamble: String) -> String {
"""
\(preamble)
package indirect enum StandardLibraryLiteralType: Sendable, Hashable {
    \(standardLibraryTypes.map({
        let generics = $0.generics.isEmpty ? ""
            : $0.generics.count == 1 ? "(LiteralType)"
            : "(\($0.generics.map({ "\($0.camelCaseName): \($0.isInteger ? "Int" : "LiteralType")" }).joined(separator: ", ")))"
        return "case \($0.camelCaseName)\(generics)"
    }).joined(separator: "\n    "))
}
"""
}