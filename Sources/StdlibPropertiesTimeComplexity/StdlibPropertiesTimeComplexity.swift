
import AnalyzerUtilities
import StdlibProperties

protocol StdlibPropertiesProtocolTimeComplexity: StdlibPropertiesProtocol {
    func timeComplexity(
        args: String
    ) -> (lowerBound: ComplexityBound, upperBound: ComplexityBound)?
}