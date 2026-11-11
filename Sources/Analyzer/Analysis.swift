
import SwiftSyntax

struct Analysis: Sendable {
    var symbolCache:SymbolCache
}

/*
// MARK: begin
extension Analysis {
    func begin(files: [SourceFileSyntax]) async -> [Complexity] {
        return await withTaskGroup(body: { group in
            for file in files {
                group.addTask {
                    return await FileAnalysis(file: file).analyze(
                        onSymbol: { _ in
                        }
                    )
                }
            }
            var results = [Complexity]()
            results.reserveCapacity(files.count)
            for await result in group {
                results.append(result)
            }
            return results
        })
    }
}*/