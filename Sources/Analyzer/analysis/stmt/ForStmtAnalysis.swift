
import SwiftSyntax

extension ForStmtSyntax {
    func analyzeComplexity(
        analyzer: inout Analyzer,
        frame: inout CodeBlockFrame
    ) {
        var newFrame = CodeBlockFrame(
            name: "for statement: \(sequence.trimmedDescription)",
            scope: frame.scope
        )
        body.statements.analyzeComplexity(analyzer: &analyzer, frame: &newFrame)

        if let list = sequence.as(SequenceExprSyntax.self) {
            let children = list.elements.children(viewMode: .all)
            var timeComplexity:TimeComplexity? = nil
            if list.elements.count == 3 {
                let expr = list.elements[children.index(after: children.startIndex)]
                if let binaryOpExpr = expr.as(BinaryOperatorExprSyntax.self) {
                    switch binaryOpExpr.operator.text {
                    case "..<":
                        timeComplexity = .init(label: "iterate ClosedRange")
                    case "...":
                        timeComplexity = .init(label: "iterate Range")
                    default:
                        break
                    }
                    if timeComplexity != nil {
                        if let upperBound = list.elements[children.index(before: children.endIndex)].as(IntegerLiteralExprSyntax.self) {
                            if let bound = Int(upperBound.literal.text) {
                                timeComplexity!.lowerBound = .literal(bound)
                                timeComplexity!.upperBound = .literal(bound)
                            }
                        }
                    }
                }
            }
            if let timeComplexity {
                newFrame.complexities.append(.init(
                    time: timeComplexity
                ))
            }
        }
        frame.dependentFrames.append(.local(newFrame))
    }
}