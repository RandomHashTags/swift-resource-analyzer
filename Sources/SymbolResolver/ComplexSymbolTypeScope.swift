
package struct ComplexSymbolTypeScope: Sendable {

    package var module:String

    @usableFromInline
    package var _storage:[String]

    package init(
        module: String
    ) {
        self.module = module
        _storage = []
    }

    @inlinable
    package var isEmpty: Bool {
        _storage.isEmpty
    }

    @inlinable
    package var count: Int {
        _storage.count
    }

    @inlinable
    package subscript(_ index: Int) -> String {
        get {
            _storage[index]
        }
        set {
            _storage[index] = newValue
        }
    }

    package func id() -> String {
        return "\(module)::\(_storage.joined(separator: "."))"
    }

    @inlinable
    package mutating func append(_ type: String) {
        _storage.append(type)
    }
}