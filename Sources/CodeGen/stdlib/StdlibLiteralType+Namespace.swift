
func namespaceString(preamble: String) -> String {
"""
\(preamble)
extension StandardLibraryLiteralType {
    package var namespace: String {
        switch self {
        \(standardLibraryTypes.map({
            let genericDeclarations = $0.generics.isEmpty ? ""
                : "(\($0.generics.map({ "let \($0.camelCaseName)" }).joined(separator: ", ")))"
            let genericNameReferences = $0.generics.map({ $0.camelCaseName }).joined(separator: ", ")
            let returned = $0.generics.isEmpty ? "\"\($0.namespace)\""
                : $0.namespace == "InlineArray" ? "\"InlineArray<\\(count), \\(element.namespace ?? \"Void\")>\""
                : "genericNamespace(key: \"\($0.namespace)\", \(genericNameReferences))"
            return "case .\($0.camelCaseName)\(genericDeclarations): return \(returned)"
        }).joined(separator: "\n        "))
        }
    }

    private func genericNamespace(
        key: String,
        _ literals: LiteralType...
    ) -> String {
        let generics = literals.map({
            guard let ns = $0.namespace else { fatalError("unsupported: \\(self)") }
            return ns
        }).joined(separator: ", ")
        return "\\(key)<\\(generics)>"
    }
}
"""
}