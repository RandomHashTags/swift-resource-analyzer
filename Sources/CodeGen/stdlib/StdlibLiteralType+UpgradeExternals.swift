

func upgradeExternalsString(preamble: String) -> String {
    let (_, one, multiple) = standardLibraryTypesSortedByGenerics
    let two = multiple.filter({ $0.generics.count == 2 })
    return """
\(preamble)
extension StandardLibraryLiteralType {
    mutating func upgradeExternals(
        selfType: String?,
        generics: Set<LiteralGenericParameter>
    ) {
        switch self {
        case \(one.map({ ".\($0.camelCaseName)(var one)" }).joined(separator: ",\n            "))
            :
            one.upgradeExternals(selfType: selfType, generics: generics)
            let key = namespace.split(separator: "<")[0]
            guard let oneNamespace = one.namespace,
                case .standardLibrary(let upgraded) = Self.parseWithGenerics(input: "\\(key)<\\(oneNamespace)>", generics: generics)
            else {
                fatalError("unsupported: \\(self)")
            }
            self = upgraded
        
        case \(two.map({ ".\($0.camelCaseName)(var one, var two)" }).joined(separator: ",\n            "))
            :
            one.upgradeExternals(selfType: selfType, generics: generics)
            two.upgradeExternals(selfType: selfType, generics: generics)
            let key = namespace.split(separator: "<")[0]
            guard let oneNamespace = one.namespace,
                let twoNamespace = two.namespace,
                case .standardLibrary(let upgraded) = Self.parseWithGenerics(input: "\\(key)<\\(oneNamespace), \\(twoNamespace)>", generics: generics)
            else {
                fatalError("unsupported: \\(self)")
            }
            self = upgraded

        case .inlineArray(let count, var literal):
            literal.upgradeExternals(selfType: selfType, generics: generics)
            self = .inlineArray(count: count, element: literal)
        default:
            break
        }
    }
}
"""
}