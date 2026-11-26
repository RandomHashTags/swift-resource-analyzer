
import AnalyzerUtilities
import SwiftSyntax

struct SymbolComplexity: Sendable {
    let symbolId:String
    var scopes = [ComplexityScope]()
}