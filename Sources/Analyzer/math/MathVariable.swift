
package struct MathVariable: Sendable {
    package internal(set) var operation:String
    var label:String

    package internal(set) var nominator:Int
    package internal(set) var denominator:Int
    package internal(set) var exponent:Int

    package internal(set) var isAbsolute:Bool
    package internal(set) var isLog:Bool
    package internal(set) var isSquareRoot:Bool
}