
import SwiftSyntax

extension ExprSyntaxProtocol {
    var assignmentExpr: AssignmentExprSyntax? {
        self.as(AssignmentExprSyntax.self)
    }

    var binaryOperatorExpr: BinaryOperatorExprSyntax? {
        self.as(BinaryOperatorExprSyntax.self)
    }

    var booleanLiteralExpr: BooleanLiteralExprSyntax? {
        self.as(BooleanLiteralExprSyntax.self)
    }

    var declReferenceExpr: DeclReferenceExprSyntax? {
        self.as(DeclReferenceExprSyntax.self)
    }

    var functionCallExpr: FunctionCallExprSyntax? {
        self.as(FunctionCallExprSyntax.self)
    }

    var integerLiteralExpr: IntegerLiteralExprSyntax? {
        self.as(IntegerLiteralExprSyntax.self)
    }

    var memberAccessExpr: MemberAccessExprSyntax? {
        self.as(MemberAccessExprSyntax.self)
    }

    var nilLiteralExpr: NilLiteralExprSyntax? {
        self.as(NilLiteralExprSyntax.self)
    }

    var sequenceExpr: SequenceExprSyntax? {
        self.as(SequenceExprSyntax.self)
    }

    var tupleExpr: TupleExprSyntax? {
        self.as(TupleExprSyntax.self)
    }

    var unresolvedTernaryExpr: UnresolvedTernaryExprSyntax? {
        self.as(UnresolvedTernaryExprSyntax.self)
    }
}