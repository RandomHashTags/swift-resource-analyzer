
import SwiftSyntax

extension DeclSyntax {
    func parseSymbols(
        module: String,
        typeScope: [String]
    ) -> [ComplexSymbol] {
        switch kind {
        case .enumDecl:
            return self.as(EnumDeclSyntax.self)!.parseSymbols(module: module, typeScope: typeScope)
        case .enumCaseDecl:
            return self.as(EnumCaseDeclSyntax.self)!.parseSymbols(module: module, typeScope: typeScope)
        case .structDecl:
            return self.as(StructDeclSyntax.self)!.parseSymbols(module: module, typeScope: typeScope)
        case .classDecl:
            return self.as(ClassDeclSyntax.self)!.parseSymbols(module: module, typeScope: typeScope)
        case .functionDecl:
            return [self.as(FunctionDeclSyntax.self)!.parseSymbol(module: module, typeScope: typeScope)]
        case .variableDecl:
            return [self.as(VariableDeclSyntax.self)!.parseSymbol(module: module, typeScope: typeScope)]
        case .extensionDecl:
            return self.as(ExtensionDeclSyntax.self)!.parseSymbols(module: module, typeScope: typeScope)
        case .initializerDecl:
            return [self.as(InitializerDeclSyntax.self)!.parseSymbol(module: module, typeScope: typeScope)]
        default:
            fatalError("unsupported: \(debugDescription)")
        }
    }
}