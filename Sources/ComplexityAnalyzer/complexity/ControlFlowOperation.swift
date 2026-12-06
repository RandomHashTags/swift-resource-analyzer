
enum ControlFlowOperation: Sendable, Equatable {
    case `continue`(label: String = "")
    case `return`(label: String = "")
    case `break`(label: String = "")
    case fatalError
}