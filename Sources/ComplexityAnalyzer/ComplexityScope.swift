
import AnalyzerUtilities
import SwiftSyntax

struct ComplexityScope: Sendable {
    let label:String
    var localVariables:[LocalVariable]
    var time:[TimeComplexity]

    private(set) var children:[ComplexityScope]

    init(
        label: String,
        localVariables: [LocalVariable] = [],
        time: [TimeComplexity] = [],
        children: [ComplexityScope] = []
    ) {
        self.label = label
        self.localVariables = localVariables
        self.time = time
        self.children = children
    }
}

// MARK: child
extension ComplexityScope {
    func newChild(label: String) -> ComplexityScope {
        .init(
            label: label,
            localVariables: localVariables
        )
    }

    mutating func appendChild(_ childScope: Self) {
        children.append(childScope)
        time.append(contentsOf: childScope.time)
    }
}

// MARK: simplify
extension ComplexityScope {
    func simplifiedTimeComplexity() -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
        var timeLowerBounds = time.map({ $0.lowerBound })
        var timeUpperBounds = time.map({ $0.upperBound })
        timeLowerBounds.simplify()
        timeUpperBounds.simplify()

        var lowerBound:ComplexityBound? = nil
        if timeLowerBounds.isEmpty {
            lowerBound = .integerLiteral(1)
        } else {
            for b in timeLowerBounds {
                if lowerBound == nil {
                    lowerBound = b
                } else {
                    lowerBound = lowerBound!.takeHighest(other: b)
                }
            }
        }

        var upperBound:ComplexityBound? = nil
        if timeUpperBounds.isEmpty {
            upperBound = .integerLiteral(1)
        } else {
            for b in timeUpperBounds {
                if upperBound == nil {
                    upperBound = b
                } else {
                    upperBound = upperBound!.takeHighest(other: b)
                }
            }
        }
        return (lowerBound ?? .unknown, upperBound ?? .unknown)
    }
}