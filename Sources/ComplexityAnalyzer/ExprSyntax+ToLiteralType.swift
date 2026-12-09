
import AnalyzerUtilities
import StdlibProperties
import StdlibPropertiesTimeComplexity
import SwiftSyntax

extension ExprSyntaxProtocol {
    func toLiteralType(
        generics: Set<LiteralGenericParameter>,
        args: LabeledExprListSyntax? = nil
    ) -> LiteralType? {
        //print("ExprSyntaxProtocol;toLiteralType;self=\(debugDescription)")
        if let intLiteral = integerLiteralExpr {
            if let _ = Int(intLiteral.literal.text) {
                return .standardLibrary(.int)
            }
            if let _ = UInt(intLiteral.literal.text) {
                return .standardLibrary(.uint)
            }
            if let _ = Int128(intLiteral.literal.text) {
                return .standardLibrary(.int128)
            }
            if let _ = UInt128(intLiteral.literal.text) {
                return .standardLibrary(.uint128)
            }
            return .opaque(.standardLibrary(.binaryInteger))
        }
        if let floatLiteral = floatLiteralExpr {
            if let _ = Float(floatLiteral.literal.text) {
                return .standardLibrary(.float)
            }
            return .opaque(.standardLibrary(.binaryFloatingPoint))
        }
        if let funcCall = functionCallExpr {
            guard let calledType = funcCall.calledExpression.toLiteralType(generics: generics, args: funcCall.arguments) else {
                fatalError("unsupported: \(funcCall.debugDescription)")
            }
            return calledType
        }
        if let member = memberAccessExpr {
            if member.base?.declReferenceExpr?.baseName.text != "Swift", let baseType = member.base?.toLiteralType(generics: generics) {
                if case let .standardLibrary(stdlibType) = baseType {
                    var symbolId = member.declName.baseName.text
                    if let args {
                        symbolId += "(\(args.symbolId()))"
                    }
                    //print("ExprSyntaxProtocol;toLiteralType;symbolId=\(symbolId)")
                    return stdlibType.returnType(symbolId: symbolId)
                }
                return baseType
            }
            return member.trimmedDescription.literalType(generics: generics)
        }
        if let tuple = tupleExpr {
            var types = [LiteralType]()
            if tuple.elements.count == 1 {
                return tuple.elements.first?.expression.toLiteralType(generics: generics)
            } else {
                for element in tuple.elements {
                    if let type = element.expression.toLiteralType(generics: generics) {
                        types.append(type)
                    }
                }
                return .tuple(types)
            }
        }
        if let seq = sequenceExpr {
            var types = [LiteralType]()
            for element in seq.elements {
                if let type = element.toLiteralType(generics: generics) {
                    types.append(type)
                }
            }
            if types.count == 3, types.first == types.last {
                switch types[1] {
                case .binaryOperation: return types.first
                default: return nil
                }
            }
            return .composition(types)
        }
        if let decl = declReferenceExpr {
            return decl.trimmedDescription.literalType(generics: generics)
        }
        if let binaryOp = binaryOperatorExpr {
            return .binaryOperation(binaryOp.operator.text)
        }
        fatalError("unsupported: \(debugDescription)")
        return nil
    }
}