
import AnalyzerUtilities

// MARK: properties
extension StandardLibraryLiteralType {
    package func properties(symbolId: String) -> [(any StdlibPropertiesProtocol)?] {
        //print("StandardLibraryLiteralType;properties;self=\(self);symbolId=\(symbolId)")
        switch self {
        case .array,
                .arraySlice,
                .contiguousArray,
                .inlineArray,
                .uniqueArray:
            return [ArraySharedProperties(rawValue: symbolId)]
        case .bool:
            return [BoolProperties(rawValue: symbolId)]
        case .int,
                .int8,
                .int16,
                .int32,
                .int64,
                .int128,
                .uint,
                .uint8,
                .uint16,
                .uint32,
                .uint64,
                .uint128:
            return [IntSharedProperties(rawValue: symbolId)]
        case .string:
            return [StringProperties(rawValue: symbolId)]
        default:
            return []
        }
    }
}

// MARK: return type
extension StandardLibraryLiteralType {
    package func returnType(symbolId: String) -> LiteralType? {
        //print("StandardLibraryLiteralType;returnType;self=\(self);symbolId=\(symbolId)")
        switch symbolId {
        case "self":
            return .standardLibrary(self)
        default:
            break
        }
        let propertiesArray = properties(symbolId: symbolId)
        for p in propertiesArray {
            if let v = p?.returnType(passedType: self) {
                return v
            }
        }
        return nil
    }
}