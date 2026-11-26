
import AnalyzerUtilities

enum ComplexityOperation: Sendable, Equatable {
    case copyOnWrite

    case booleanLiteral
    case integerLiteral
    case stringLiteral

    case binaryOperation(binaryOp: String)
    case functionCall(symbol: String, args: [LocalVariable])
    case functionBody(symbol: String, args: [LocalVariable], bodyOps: [Self])

    case ifLet(symbol: String)

    indirect case assignment(symbol: String, toValue: Self)
    indirect case comparison(symbol: String, comparisonOp: Self)
    indirect case initializer(args: [LocalVariable], body: [Self])
    indirect case guardStatement(conditionOp: Self, elseOp: ControlFlowOperation)
    indirect case ternary(trueOp: Self, falseOp: Self)

    indirect case loopFor(count: Int, operations: [Self])
    indirect case loopWhile(conditions: [Self], operations: [Self])

    indirect case sequenceOfOperations([Self])
}