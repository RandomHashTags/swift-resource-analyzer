
import FoundationEssentials

package struct Complexity: Sendable {
    let id = UUID()
    package internal(set) var time:TimeComplexity
    //var space:Void

    init(
        time: TimeComplexity = .init()
    ) {
        self.time = time
    }
}