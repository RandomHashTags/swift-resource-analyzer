
import SwiftSyntax
import SwiftSyntaxMacros
import SymbolResolver
import Testing

@Suite
struct SymbolResolverTests {
    let module = "SymbolResolverTests"
}

// MARK: function + generics
extension SymbolResolverTests {
    @Test
    func globalFunctionWithGenerics() throws {
        let sourceFile = SourceFileSyntax("""
        func functionWithGenerics<T, U: ~Copyable & ~Escapable>(
            one: some StringProtocol,
            two: T,
            three: borrowing U
        ) where T: StringProtocol, U: Sendable {
        }
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 1)

        let symbol = indexer.symbols.first!
        #expect(symbol.key == "\(module)::functionWithGenerics(one:,two:,three:)")

        try #require(symbol.value.parameters.count == 3)
        #expect(symbol.value.parameters[0].type == .opaque(.standardLibrary(.stringProtocol)))
        #expect(symbol.value.parameters[1].type == .genericParameter(.init(name: "T", conformances: [.standardLibrary(.stringProtocol)], equals: [])))
        #expect(symbol.value.parameters[2].type == .borrowing(.genericParameter(.init(name: "U", conformances: [.suppressed(.standardLibrary(.copyable)), .suppressed(.standardLibrary(.escapable)), .standardLibrary(.sendable)], equals: []))))
    }
}

// MARK: task
extension SymbolResolverTests {
    @Test
    func asyncTaskFunction() throws {
        let sourceFile = SourceFileSyntax("""
        func taskFunction<T, E: Error>(
            with task: Task<T, E>
        ) async {
            let _ = await task.result
        }
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 1)

        let symbol = indexer.symbols.first!
        #expect(symbol.key == "\(module)::taskFunction(with:) async")

        try #require(symbol.value.parameters.count == 1)
        #expect(symbol.value.parameters[0].type == .standardLibrary(.task(
            successType: .genericParameter(.init(name: "T", conformances: [], equals: [])),
            failureType: .genericParameter(.init(name: "E", conformances: [.standardLibrary(.error)], equals: []))
        )))
    }
}

// MARK: struct
extension SymbolResolverTests {
    @Test
    func structDecl() throws {
        let sourceFile = SourceFileSyntax("""
        struct Hoopla: ~Copyable {
            let _array1:UniqueArray<Int>
            let _array2:[5 of Bool]
            let _array3:[UInt8]

            init(one: String, two: String) {}
            init(three: Int, four: [Int], five six: Bool) {}
            init?(random: Bool) {}

            static func hooplaStaticFunction() -> String {
                ""
            }

            func hooplaFunction() -> Bool {
                return true
            }

            func hooplaFunction() -> Int {
                return 1
            }

            func hooplaFunctionWithGenerics<T, U: ~Copyable>(
                one: some StringProtocol,
                two: T,
                three: borrowing U
            ) {
            }

            lazy var hooplaLazyComputedProperty: Bool = {
                return Bool.random()
            }()
        }
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 12)

        #expect(indexer.symbols["\(module)::Hoopla"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla.hooplaStaticFunction() -> String"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla (value)._array1"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla (value)._array2"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla (value)._array3"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla.init(one:,two:)"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla.init(three:,four:,five:)"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla.init?(random:)"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla (value).hooplaFunction() -> Bool"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla (value).hooplaFunction() -> Int"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla (value).hooplaFunctionWithGenerics(one:,two:,three:)"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla (value).hooplaLazyComputedProperty"] != nil)
    }
}

// MARK: enum
extension SymbolResolverTests {
    @Test
    func enumDecl() throws {
        let sourceFile = SourceFileSyntax("""
        enum DayOfWeek: Sendable {
            case sunday
            case monday
            case tuesday
            case wednesday(isHumpDay: Bool)
            case thursday, friday, saturday

            indirect case recursive(Self)

            func enumFunction1() {}
            static func enumStaticFunction1() {}
        }
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 11)

        #expect(indexer.symbols["\(module)::DayOfWeek"] != nil)
        #expect(indexer.symbols["\(module)::DayOfWeek (value).enumFunction1()"] != nil)
        #expect(indexer.symbols["\(module)::DayOfWeek.enumStaticFunction1()"] != nil)
        #expect(indexer.symbols["\(module)::DayOfWeek.sunday"] != nil)
        #expect(indexer.symbols["\(module)::DayOfWeek.monday"] != nil)
        #expect(indexer.symbols["\(module)::DayOfWeek.tuesday"] != nil)
        try #require(indexer.symbols["\(module)::DayOfWeek.wednesday(isHumpDay:)"]?.parameters.count == 1)
        #expect(indexer.symbols["\(module)::DayOfWeek.thursday"] != nil)
        #expect(indexer.symbols["\(module)::DayOfWeek.friday"] != nil)
        #expect(indexer.symbols["\(module)::DayOfWeek.saturday"] != nil)
        try #require(indexer.symbols["\(module)::DayOfWeek.recursive(_:)"]?.parameters.count == 1)
        #expect(indexer.symbols["\(module)::DayOfWeek.recursive(_:)"]?.parameters[0].type == .external("\(module)::DayOfWeek"))
    }
}

// MARK: class
extension SymbolResolverTests {
    @Test
    func classDecl() throws {
        let sourceFile = SourceFileSyntax("""
        class Critter {
            static func critterStaticFunction() {}

            init() {}

            func critterFunction() {}
        }
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 4)

        #expect(indexer.symbols["\(module)::Critter"] != nil)
        #expect(indexer.symbols["\(module)::Critter.critterStaticFunction()"] != nil)
        #expect(indexer.symbols["\(module)::Critter.init()"] != nil)
        #expect(indexer.symbols["\(module)::Critter (value).critterFunction()"] != nil)
    }
}

// MARK: extension
extension SymbolResolverTests {
    @Test
    func extensionDecl() throws {
        let sourceFile = SourceFileSyntax("""
        extension Hoopla {
            struct Doopla {
                init() {}
                func hooplaDooplaFunction() {}
            }

            func hooplaExtensionFunction(_ rly: Bool) {}
        }
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 4)

        #expect(indexer.symbols["\(module)::Hoopla.Doopla"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla.Doopla.init()"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla.Doopla (value).hooplaDooplaFunction()"] != nil)
        #expect(indexer.symbols["\(module)::Hoopla (value).hooplaExtensionFunction(_:)"] != nil)
    }
}

// MARK: global variable
extension SymbolResolverTests {
    @Test
    func globalVariable() throws {
        let sourceFile = SourceFileSyntax("""
        let globalVariable = 0
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 1)

        #expect(indexer.symbols["\(module)::globalVariable"] != nil)
    }
}

// MARK: tuples
extension SymbolResolverTests {
    @Test
    func tuples() throws {
        let sourceFile = SourceFileSyntax("""
        func mario<Daisy, Peach>(
            _ luigi: (Int, String, Bool, (Daisy, Peach)),
            _ bowser: ([Int], [5 of Bool])
        ) {
        }
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 1)

        #expect(indexer.symbols["\(module)::mario(_:,_:)"]?.parameters[0].type == .tuple([
            .standardLibrary(.int),
            .standardLibrary(.string),
            .standardLibrary(.boolean),
            .tuple([
                .genericParameter(.init(name: "Daisy", conformances: [], equals: [])),
                .genericParameter(.init(name: "Peach", conformances: [], equals: []))
            ]),
        ]))
        #expect(indexer.symbols["\(module)::mario(_:,_:)"]?.parameters[1].type == .tuple([
            .standardLibrary(.array(.standardLibrary(.int))),
            .standardLibrary(.inlineArray(size: 5, .standardLibrary(.boolean)))
        ]))
    }
}

// MARK: parameter packs
extension SymbolResolverTests {
    @Test
    func parameterPack() throws {
        let sourceFile = SourceFileSyntax("""
        func hawk2uh1<each T>(
            spitOnThatThang: repeat each T
        ) {
        }

        func hawk2uh2<each T>(
            spitOnThatThang: (repeat each T)
        ) {
        }

        func hawk2uh3<each T, each U: Sendable>(
            spitOnThatThang: (repeat each T, repeat each U)
        ) {
        }
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 3)

        #expect(indexer.symbols["\(module)::hawk2uh1(spitOnThatThang:)"]?.parameters[0].type == .parameterPack(.genericParameter(.init(name: "T", conformances: [], equals: []))))
        #expect(indexer.symbols["\(module)::hawk2uh2(spitOnThatThang:)"]?.parameters[0].type == .tuple([
            .parameterPack(.genericParameter(.init(name: "T", conformances: [], equals: [])))
        ]))
        #expect(indexer.symbols["\(module)::hawk2uh3(spitOnThatThang:)"]?.parameters[0].type == .tuple([
            .parameterPack(.genericParameter(.init(name: "T", conformances: [], equals: []))),
            .parameterPack(.genericParameter(.init(name: "U", conformances: [.standardLibrary(.sendable)], equals: [])))
        ]))
    }
}

// MARK: closure
extension SymbolResolverTests {
    @Test
    func closure() throws {
        let sourceFile = SourceFileSyntax("""
        func functionWithClosure1(_ closure: (inout Swift.Int, borrowing Swift::Int) -> Void) {}
        func functionWithClosure2(_ closure: (inout Swift.Int, borrowing Swift::Int) throws -> Void) {}
        func functionWithClosure3(_ closure: (inout Int, borrowing Int) throws(ImaginaryError) -> Result<Bool, Never>) {}
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 3)

        #expect(indexer.symbols["\(module)::functionWithClosure1(_:)"] != nil)
        #expect(indexer.symbols["\(module)::functionWithClosure1(_:)"]?.parameters[0].type == .function(
            parameters: [
                .inout(.standardLibrary(.int)),
                .borrowing(.standardLibrary(.int))
            ],
            isAsync: false,
            throwsType: nil,
            returns: .standardLibrary(.void)
        ))

        #expect(indexer.symbols["\(module)::functionWithClosure2(_:)"] != nil)
        #expect(indexer.symbols["\(module)::functionWithClosure2(_:)"]?.parameters[0].type == .function(
            parameters: [
                .inout(.standardLibrary(.int)),
                .borrowing(.standardLibrary(.int))
            ],
            isAsync: false,
            throwsType: .existential(.standardLibrary(.error)),
            returns: .standardLibrary(.void)
        ))

        #expect(indexer.symbols["\(module)::functionWithClosure3(_:)"] != nil)
        #expect(indexer.symbols["\(module)::functionWithClosure3(_:)"]?.parameters[0].type == .function(
            parameters: [
                .inout(.standardLibrary(.int)),
                .borrowing(.standardLibrary(.int))
            ],
            isAsync: false,
            throwsType: .external("ImaginaryError"),
            returns: .standardLibrary(.result(successType: .standardLibrary(.boolean), errorType: .standardLibrary(.never)))
        ))
    }
}

// MARK: variadic parameters
extension SymbolResolverTests {
    @Test
    func variadicParameters() throws {
        let sourceFile = SourceFileSyntax("""
        func say9ThreeTimes(_ numbers: UInt8...) {
        }
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 1)

        #expect(indexer.symbols["\(module)::say9ThreeTimes(_:)"]?.parameters[0].type == .variadicParameters(.standardLibrary(.uint8)))
    }
}

// MARK: typealiases
extension SymbolResolverTests {
    @Test
    func typealiases() throws {
        let sourceFile = SourceFileSyntax("""
        typealias Integer = Int
        typealias Integer2 = Integer
        typealias IntegerArray = Collection<Int>
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 3)

        #expect(indexer.symbols["\(module)::Integer"] != nil)
        #expect(indexer.symbols["\(module)::Integer2"] != nil)
        #expect(indexer.symbols["\(module)::IntegerArray"] != nil)
    }
}

// MARK: protocol
extension SymbolResolverTests {
    @Test
    func protocolDecl() throws {
        let sourceFile = SourceFileSyntax("""
        protocol AbstractSet: Sendable, ~Copyable {
            associatedtype Element:Sendable & ~Copyable

            static var isNoncopyable: String { get }

            init(minimumCapacity: Int)

            var isEmpty: Bool { get }

            func filter(where condition: (borrowing Element) -> Bool) -> UniqueArray<Element>

            mutating func removeAll(where condition: (borrowing Element) -> Bool)
        }
        """)
        var indexer = SymbolResolver()
        try indexer.index(module: module, sourceFile: sourceFile)
        try #require(indexer.symbols.count == 7)

        #expect(indexer.symbols["\(module)::AbstractSet"] != nil)
        #expect(indexer.symbols["\(module)::AbstractSet.Element"] != nil)
        #expect(indexer.symbols["\(module)::AbstractSet.init(minimumCapacity:)"] != nil)
        #expect(indexer.symbols["\(module)::AbstractSet.isNoncopyable"] != nil)
        #expect(indexer.symbols["\(module)::AbstractSet (value).isEmpty"] != nil)
        #expect(indexer.symbols["\(module)::AbstractSet (value).filter(where:) -> UniqueArray<Element>"] != nil)
        #expect(indexer.symbols["\(module)::AbstractSet (value).removeAll(where:)"] != nil)
    }
}