
func parseNoGenericsString(preamble: String) -> String {
    let (types, _, _) = standardLibraryTypesSortedByGenerics
    return """
\(preamble)
extension StandardLibraryLiteralType {
    package static func _parseNoGenerics(_ input: some StringProtocol) -> StandardLibraryLiteralType? {
        switch input {
        \(types.map({ "case \"\($0.namespace)\": .\($0.camelCaseName)" }).joined(separator: "\n        "))
        default: nil
        }
    }
}
"""
}