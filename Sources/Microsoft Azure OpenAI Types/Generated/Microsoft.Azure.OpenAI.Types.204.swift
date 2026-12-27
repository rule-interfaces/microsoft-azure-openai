public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoCodeInterpreterToolParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.AutoCodeInterpreterToolParam.TypeValue
        public var fileIds: [String]?
        public var memoryLimit: Microsoft.Azure.OpenAI.AutoCodeInterpreterToolParam.MemoryLimit?
        public var networkPolicy: Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam?

        public init(
            fileIds: [String]? = nil,
            memoryLimit: Microsoft.Azure.OpenAI.AutoCodeInterpreterToolParam.MemoryLimit? = nil,
            networkPolicy: Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam? = nil
        ) {
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
            self.type = .auto
        }

        private init(
            type: Microsoft.Azure.OpenAI.AutoCodeInterpreterToolParam.TypeValue,
            fileIds: [String]?,
            memoryLimit: Microsoft.Azure.OpenAI.AutoCodeInterpreterToolParam.MemoryLimit?,
            networkPolicy: Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam?
        ) {
            self.type = type
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
        }
    }
}

extension Microsoft.Azure.OpenAI.AutoCodeInterpreterToolParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.AutoCodeInterpreterToolParam.MemoryLimit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1g": ._1G
            case "4g": ._4G
            case "16g": ._16G
            case "64g": ._64G
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1G: "1g"
        case ._4G: "4g"
        case ._16G: "16g"
        case ._64G: "64g"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.AutoCodeInterpreterToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auto
    }
}

extension Microsoft.Azure.OpenAI.AutoCodeInterpreterToolParam {
    public enum MemoryLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1G
        case _4G
        case _16G
        case _64G
        case other(String)
    }
}
