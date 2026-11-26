
import AnalyzerUtilities
import FoundationEssentials
import SwiftSyntax

package struct CodeBlockFrame: Sendable {
    let uuid = UUID()
    let visibility:SymbolVisibility
    let label:String

    var scope:CodeScope

    package internal(set) var complexities = [Complexity]()

    var localVariables = [LocalVariable]()

    var childFrames = [DependentReferenceFrame]()
    var siblingFrames = [DependentReferenceFrame]()
    var subFrames = [DependentReferenceFrame]()
}

// MARK: sub frame
extension CodeBlockFrame {
    func subFrame(
        visibility: SymbolVisibility,
        label: String
    ) -> CodeBlockFrame {
        .init(
            visibility: visibility,
            label: label,
            scope: scope,
            localVariables: localVariables
        )
    }
}

// MARK: time complexity desc
extension CodeBlockFrame {
    func timeComplexityDescription() -> (lowerBound: ComplexityBound, upperBound: ComplexityBound) {
        var maxLower = [ComplexityBound]()
        var maxUpper = [ComplexityBound]()
        for complexity in complexities {
            maxLower.append(complexity.time.lowerBound)
            maxUpper.append(complexity.time.upperBound)
        }

        /*if !childFrames.isEmpty {
            for frame in childFrames {
                switch frame {
                case .local(let localFrame):
                    let localFrameTimeComplexity = localFrame.timeComplexityDescription()
                    maxLower.append(localFrameTimeComplexity.lowerBound)
                    maxUpper.append(localFrameTimeComplexity.upperBound)
                case .external(let symbol, let label):
                    maxLower.append(.external(symbol))
                    maxUpper.append(.external(symbol))
                }
            }
        }*/

        if !siblingFrames.isEmpty {
            for frame in siblingFrames {
                switch frame {
                case .local(let localFrame):
                    let localFrameTimeComplexity = localFrame.timeComplexityDescription()
                    maxLower.append(localFrameTimeComplexity.lowerBound)
                    maxUpper.append(localFrameTimeComplexity.upperBound)
                case .external(let symbol, let label):
                    maxLower.append(.external(symbol))
                    maxUpper.append(.external(symbol))
                }
            }
        }

        if !subFrames.isEmpty {
            var subLower = [ComplexityBound]()
            var subUpper = [ComplexityBound]()

            for frame in subFrames {
                switch frame {
                case .local(let localFrame):
                    let localFrameTimeComplexity = localFrame.timeComplexityDescription()
                    subLower.append(localFrameTimeComplexity.lowerBound)
                    subUpper.append(localFrameTimeComplexity.upperBound)
                case .external(let symbol, let label):
                    subLower.append(.external(symbol))
                    subUpper.append(.external(symbol))
                }
            }

            subLower.simplify()
            if !subLower.isEmpty {
                maxLower.append(.maximum(subLower))
            }

            subUpper.simplify()
            if !subUpper.isEmpty {
                maxUpper.append(.maximum(subUpper))
            }
        }
        maxLower.simplify()
        maxUpper.simplify()
        
        var lowerBound = ComplexityBound.maximum(maxLower)
        if maxLower.isEmpty {
            lowerBound = .integerLiteral(1)
        } else if maxLower.count == 1 {
            lowerBound = maxLower[0]
        }

        var upperBound = ComplexityBound.maximum(maxUpper)
        if maxUpper.isEmpty {
            upperBound = .integerLiteral(1)
        } else if maxUpper.count == 1 {
            upperBound = maxUpper[0]
        }
        return (lowerBound, upperBound)
    }
}

// MARK: description
extension CodeBlockFrame: CustomStringConvertible {
    package var description: String {
        let localVariablesDescription = localVariables.isEmpty ? "" : "localVariables: [\n        \(localVariables.map({ "\($0)" }).joined(separator: ",\n        "))\n    ],"
        //let complexitiesDescription = complexities.isEmpty ? "" : "\n        \(complexities.map({ "\($0)" }).joined(separator: ",\n        "))\n    "
        let childFramesDescription = childFrames.isEmpty ? "" : "childFrames: [\n        \(childFrames.map({ "\($0)" }).joined(separator: ",\n        "))\n    ],"
        let siblingFramesDescription = siblingFrames.isEmpty ? "" : "siblingFrames: [\n        \(siblingFrames.map({ "\($0)" }).joined(separator: ",\n        "))\n    ],"
        let subFramesDescription = subFrames.isEmpty ? "" : "subFrames: [\n        \(subFrames.map({ "\($0)" }).joined(separator: ",\n        "))\n    ]"
        let timeComplexityDesc = timeComplexityDescription()
        return """
        CodeBlockFrame(
            uuid: \(uuid),
            visibility: \(visibility),
            label: \(label),
            scope: \(scope),
            \(localVariablesDescription)
            timeComplexityLowerBound: \(timeComplexityDesc.lowerBound),
            timeComplexityUpperBound: \(timeComplexityDesc.upperBound),
            \(childFramesDescription)
            \(siblingFramesDescription)
            \(subFramesDescription)
        )
        """
    }
}