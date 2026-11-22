
import AnalyzerUtilities
import SwiftSyntax

extension DeclSyntax {
    func parseSymbols(
        module: String,
        typeScope: ComplexSymbolTypeScope,
        generics: Set<LiteralGenericParameter>
    ) -> [ComplexSymbol] {
        switch kind {
        case .enumDecl:
            return self.as(EnumDeclSyntax.self)!.parseSymbols(module: module, typeScope: typeScope, generics: generics)
        case .enumCaseDecl:
            return self.as(EnumCaseDeclSyntax.self)!.parseSymbols(module: module, typeScope: typeScope, generics: generics)
        case .structDecl:
            return self.as(StructDeclSyntax.self)!.parseSymbols(module: module, typeScope: typeScope, generics: generics)
        case .classDecl:
            return self.as(ClassDeclSyntax.self)!.parseSymbols(module: module, typeScope: typeScope, generics: generics)
        case .functionDecl:
            return [self.as(FunctionDeclSyntax.self)!.parseSymbol(module: module, typeScope: typeScope, generics: generics)]
        case .variableDecl:
            return [self.as(VariableDeclSyntax.self)!.parseSymbol(module: module, typeScope: typeScope, generics: generics)]
        case .extensionDecl:
            return self.as(ExtensionDeclSyntax.self)!.parseSymbols(module: module, typeScope: typeScope, generics: generics)
        case .initializerDecl:
            return [self.as(InitializerDeclSyntax.self)!.parseSymbol(module: module, typeScope: typeScope, generics: generics)]
        case .typeAliasDecl:
            return [self.as(TypeAliasDeclSyntax.self)!.parseSymbol(module: module, typeScope: typeScope, generics: generics)]
        case .protocolDecl:
            return self.as(ProtocolDeclSyntax.self)!.parseSymbols(module: module, typeScope: typeScope, generics: generics)
        case .associatedTypeDecl:
            return [self.as(AssociatedTypeDeclSyntax.self)!.parseSymbol(module: module, typeScope: typeScope, generics: generics)]
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}