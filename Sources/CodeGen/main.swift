
import Foundation

var generationPath = #filePath
generationPath.removeLast("CodeGen/main.swift".count)
generationPath += "AnalyzerUtilities/generated"


let sourceDestination = URL(filePath: generationPath)
try FileManager.default.createDirectory(
    atPath: sourceDestination.path,
    withIntermediateDirectories: true,
    attributes: nil
)

try await withThrowingDiscardingTaskGroup { group in
    group.addTask {
        try await generateStdlibLiteralType()
    }
    group.addTask {
        try await generateStdlibLiteralTypeNamespace()
    }
    group.addTask {
        try await generateStdlibLiteralTypeParseNoGenerics()
    }
    group.addTask {
        try await generateStdlibLiteralTypeParseWithGenerics()
    }
    group.addTask {
        try await generateStdlibLiteralTypeUpgradeExternals()
    }
}

func writeToDisk(write: Bool, folder: String, _ values: [(fileName: String, content: String)]) async throws {
    /*guard write else {
        for (fileName, content) in values {
            print("\(fileName)=\n\(content)")
        }
        return
    }*/
    let destination = sourceDestination.appending(component: folder)
    try FileManager.default.createDirectory(
        atPath: destination.path,
        withIntermediateDirectories: true,
        attributes: nil
    )
    try await withThrowingDiscardingTaskGroup { group in
        for (fileName, content) in values {
            group.addTask {
                let url = destination.appending(component: fileName)
                if FileManager.default.fileExists(atPath: url.path) {
                    let contents = content.data(using: .utf8)
                    FileManager.default.createFile(atPath: url.path, contents: contents)
                } else {
                    try content.write(to: url, atomically: true, encoding: .utf8)
                }
            }
        }
    }
}

let actuallyWrite = true

private func preamble() -> String {
    """
// DO NOT MANUALLY EDIT!
//
// GENERATED \(Date())

"""
}

func generateStdlibLiteralType() async throws {
    try await writeToDisk(write: actuallyWrite, folder: "stdlib", [("StandardLibraryLiteralType.swift", enumString(preamble: preamble()))])
}

func generateStdlibLiteralTypeNamespace() async throws {
    try await writeToDisk(write: actuallyWrite, folder: "stdlib", [("StandardLibraryLiteralType+Namespace.swift", namespaceString(preamble: preamble()))])
}

func generateStdlibLiteralTypeParseNoGenerics() async throws {
    try await writeToDisk(write: actuallyWrite, folder: "stdlib", [("StandardLibraryLiteralType+ParseNoGenerics.swift", parseNoGenericsString(preamble: preamble()))])
}

func generateStdlibLiteralTypeParseWithGenerics() async throws {
    try await writeToDisk(write: actuallyWrite, folder: "stdlib", [("StandardLibraryLiteralType+ParseWithGenerics.swift", parseWithGenericsString(preamble: preamble()))])
}

func generateStdlibLiteralTypeUpgradeExternals() async throws {
    try await writeToDisk(write: actuallyWrite, folder: "stdlib", [("StandardLibraryLiteralType+UpgradeExternals.swift", upgradeExternalsString(preamble: preamble()))])
}