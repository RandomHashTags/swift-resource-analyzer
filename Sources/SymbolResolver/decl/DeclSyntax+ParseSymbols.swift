
import AnalyzerUtilities
import SwiftSyntax

extension DeclSyntax {
    func parseSymbols(
        typeScope: ComplexSymbolTypeScope,
        generics: Set<LiteralGenericParameter>
    ) -> [ComplexSymbol] {
        switch kind {
        case .enumDecl:
            return self.as(EnumDeclSyntax.self)!.parseSymbols(typeScope: typeScope, generics: generics)
        case .enumCaseDecl:
            return self.as(EnumCaseDeclSyntax.self)!.parseSymbols(typeScope: typeScope, generics: generics)
        case .structDecl:
            return self.as(StructDeclSyntax.self)!.parseSymbols(typeScope: typeScope, generics: generics)
        case .classDecl:
            return self.as(ClassDeclSyntax.self)!.parseSymbols(typeScope: typeScope, generics: generics)
        case .functionDecl:
            return [self.as(FunctionDeclSyntax.self)!.parseSymbol(typeScope: typeScope, generics: generics)]
        case .variableDecl:
            return [self.as(VariableDeclSyntax.self)!.parseSymbol(typeScope: typeScope, generics: generics)]
        case .extensionDecl:
            return self.as(ExtensionDeclSyntax.self)!.parseSymbols(typeScope: typeScope, generics: generics)
        case .initializerDecl:
            return [self.as(InitializerDeclSyntax.self)!.parseSymbol(typeScope: typeScope, generics: generics)]
        case .typeAliasDecl:
            return [self.as(TypeAliasDeclSyntax.self)!.parseSymbol(typeScope: typeScope, generics: generics)]
        case .protocolDecl:
            return self.as(ProtocolDeclSyntax.self)!.parseSymbols(typeScope: typeScope, generics: generics)
        case .associatedTypeDecl:
            return [self.as(AssociatedTypeDeclSyntax.self)!.parseSymbol(typeScope: typeScope, generics: generics)]
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}