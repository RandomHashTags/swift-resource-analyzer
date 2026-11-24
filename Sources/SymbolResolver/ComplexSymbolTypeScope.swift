
public struct ComplexSymbolTypeScope: Sendable {
    @usableFromInline
    var _storage:[String]

    init() {
        _storage = []
    }

    @inlinable
    public var isEmpty: Bool {
        _storage.isEmpty
    }

    @inlinable
    public var count: Int {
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

    public func id() -> String? {
        return _storage.isEmpty ? nil : "\(_storage.joined(separator: "."))"
    }

    @inlinable
    package mutating func append(_ type: String) {
        _storage.append(type)
    }
}