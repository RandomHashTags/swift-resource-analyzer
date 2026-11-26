
import SwiftSyntax

// MARK: FunctionParameterList
extension FunctionParameterListSyntax {
    package func toLocalVariables(
        selfType: String?,
        generics: Set<LiteralGenericParameter>
    ) -> [LocalVariable] {
        var array = [LocalVariable]()
        array.reserveCapacity(count)

        for parameter in self {
            let parameterName = parameter.secondName?.text ?? parameter.firstName.text
            var parameterTypeLiteral = parameter.type.literalType(selfType: selfType, generics: generics)
            if parameter.ellipsis != nil {
                parameterTypeLiteral = .variadicParameters(parameterTypeLiteral)
            }
            array.append(.init(
                name: parameterName,
                type: parameterTypeLiteral
            ))
        }
        return array
    }
}

// MARK: EnumCaseParameterList
extension EnumCaseParameterListSyntax {
    package func toLocalVariables(
        selfType: String?,
        generics: Set<LiteralGenericParameter>
    ) -> [LocalVariable] {
        var array = [LocalVariable]()
        array.reserveCapacity(count)

        for parameter in self {
            let parameterName = parameter.secondName?.text ?? parameter.firstName?.text ?? ""
            let parameterTypeLiteral = parameter.type.literalType(selfType: selfType, generics: generics)
            array.append(.init(
                name: parameterName,
                type: parameterTypeLiteral
            ))
        }
        return array
    }
}

// MARK: Type
extension TypeSyntax {
    func literalType(
        selfType: String?,
        generics: Set<LiteralGenericParameter>
    ) -> LiteralType {
        var literal:LiteralType
        if let identifier = self.as(IdentifierTypeSyntax.self) {
            var target = identifier.name.text
            if let identifierGenerics = identifier.genericArgumentClause {
                target += identifierGenerics.trimmedDescription
            }
            literal = target.literalType
        } else if let arrayType = self.as(ArrayTypeSyntax.self) {
            literal = arrayType.trimmedDescription.literalType
        } else if let someOrAny = self.as(SomeOrAnyTypeSyntax.self) {
            if someOrAny.someOrAnySpecifier.text == "some" {
                literal = .opaque(someOrAny.constraint.trimmedDescription.literalType)
            } else {
                literal = .existential(someOrAny.constraint.trimmedDescription.literalType)
            }
        } else if let attributed = self.as(AttributedTypeSyntax.self) {
            literal = attributed.literalType(generics: generics)
        } else if let suppressed = self.as(SuppressedTypeSyntax.self) {
            let suppressedLiteral = suppressed.type.literalType(selfType: selfType, generics: generics)
            literal = .suppressed(suppressedLiteral)
        } else if let composition = self.as(CompositionTypeSyntax.self) {
            var literals = [LiteralType]()
            for e in composition.elements {
                literals.append(e.type.literalType(selfType: selfType, generics: generics))
            }
            literal = .composition(literals)
        } else if let tupleType = self.as(TupleTypeSyntax.self) {
            var tupleLiterals = [LiteralType]()
            for element in tupleType.elements {
                tupleLiterals.append(element.type.literalType(selfType: selfType, generics: generics))
            }
            literal = .tuple(tupleLiterals)
        } else if let packExpansionType = self.as(PackExpansionTypeSyntax.self) {
            if let packElement = packExpansionType.repetitionPattern.as(PackElementTypeSyntax.self) {
                literal = .parameterPack(packElement.pack.literalType(selfType: selfType, generics: generics))
            } else {
                fatalError("unsupported: \(packExpansionType.debugDescription)")
            }
        } else if let inlineArrayType = self.as(InlineArrayTypeSyntax.self) {
            switch inlineArrayType.element.argument {
            case .type(let type):
                literal = type.literalType(selfType: selfType, generics: generics)
            default:
                fatalError("unsupported: \(inlineArrayType.debugDescription)")
            }
            switch inlineArrayType.count.argument {
            case .expr(let expr):
                if let integerLiteralExpr = expr.integerLiteralExpr {
                    if let size = Int(integerLiteralExpr.literal.text) {
                        literal = .standardLibrary(.inlineArray(size: size, literal))
                    } else {
                        fatalError("unsupported: \(integerLiteralExpr.debugDescription)")
                    }
                } else {
                    fatalError("unsupported: \(expr.debugDescription)")
                }
            default:
                fatalError("unsupported: \(inlineArrayType.debugDescription)")
            }
        } else if let function = self.as(FunctionTypeSyntax.self) {
            var parameters = [LiteralType]()
            for parameter in function.parameters {
                parameters.append(parameter.type.literalType(selfType: selfType, generics: generics))
            }
            var throwsType:LiteralType? = nil
            if let throwsClause = function.effectSpecifiers?.throwsClause {
                throwsType = throwsClause.type?.literalType(selfType: selfType, generics: generics) ?? .existential(.standardLibrary(.error))
            }
            literal = .function(
                parameters: parameters,
                isAsync: function.effectSpecifiers?.asyncSpecifier != nil,
                throwsType: throwsType,
                returns: function.returnClause.type.literalType(selfType: selfType, generics: generics)
            )
        } else {
            fatalError("unsupported: \(debugDescription)")
        }
        literal.upgradeExternals(selfType: selfType, generics: generics)
        return literal
    }
}

// MARK: AttributedType
extension AttributedTypeSyntax {
    fileprivate func literalType(
        generics: Set<LiteralGenericParameter>
    ) -> LiteralType {
        var literalType:LiteralType? = nil
        var baseLiteralType = baseType.trimmedDescription.literalType
        if case let .external(s) = baseLiteralType, let generic = generics.first(where: { $0.name == s }) {
            baseLiteralType = .genericParameter(generic)
        }
        for specifier in specifiers.reversed() {
            if literalType == nil {
                switch specifier {
                case .simpleTypeSpecifier(let simpleSpecifier):
                    switch simpleSpecifier.specifier.text {
                    case "borrowing": literalType = .borrowing(baseLiteralType)
                    case "consuming": literalType = .consuming(baseLiteralType)
                    case "inout":     literalType = .inout(baseLiteralType)
                    case "sending":   literalType = .sending(baseLiteralType)
                    default:          fatalError("unsupported: \(simpleSpecifier.debugDescription)")
                    }
                default:
                    fatalError("unsupported: \(specifier.debugDescription)")
                }
            } else {
                switch specifier {
                case .simpleTypeSpecifier(let simpleSpecifier):
                    switch simpleSpecifier.specifier.text {
                    case "borrowing": literalType = .borrowing(literalType!)
                    case "consuming": literalType = .consuming(literalType!)
                    case "inout":     literalType = .inout(literalType!)
                    case "sending":   literalType = .sending(literalType!)
                    default:          fatalError("unsupported: \(simpleSpecifier.debugDescription)")
                    }
                default:
                    fatalError("unsupported: \(specifier.debugDescription)")
                }
            }
        }
        guard let literalType else {
            fatalError("unsupported: \(debugDescription)")
        }
        return literalType
    }
}