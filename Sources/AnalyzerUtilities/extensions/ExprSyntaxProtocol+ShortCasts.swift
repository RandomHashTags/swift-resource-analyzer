
import SwiftSyntax

extension ExprSyntaxProtocol {
    package var assignmentExpr: AssignmentExprSyntax? {
        self.as(AssignmentExprSyntax.self)
    }

    package var binaryOperatorExpr: BinaryOperatorExprSyntax? {
        self.as(BinaryOperatorExprSyntax.self)
    }

    package var booleanLiteralExpr: BooleanLiteralExprSyntax? {
        self.as(BooleanLiteralExprSyntax.self)
    }

    package var declReferenceExpr: DeclReferenceExprSyntax? {
        self.as(DeclReferenceExprSyntax.self)
    }

    package var functionCallExpr: FunctionCallExprSyntax? {
        self.as(FunctionCallExprSyntax.self)
    }

    package var integerLiteralExpr: IntegerLiteralExprSyntax? {
        self.as(IntegerLiteralExprSyntax.self)
    }

    package var floatLiteralExpr: FloatLiteralExprSyntax? {
        self.as(FloatLiteralExprSyntax.self)
    }

    package var memberAccessExpr: MemberAccessExprSyntax? {
        self.as(MemberAccessExprSyntax.self)
    }

    package var nilLiteralExpr: NilLiteralExprSyntax? {
        self.as(NilLiteralExprSyntax.self)
    }

    package var sequenceExpr: SequenceExprSyntax? {
        self.as(SequenceExprSyntax.self)
    }

    package var tupleExpr: TupleExprSyntax? {
        self.as(TupleExprSyntax.self)
    }

    package var unresolvedTernaryExpr: UnresolvedTernaryExprSyntax? {
        self.as(UnresolvedTernaryExprSyntax.self)
    }
}