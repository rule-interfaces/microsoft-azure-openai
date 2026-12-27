public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerAutoParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ContainerAutoParam.TypeValue
        public var fileIds: [String]?
        public var memoryLimit: Microsoft.Azure.OpenAI.ContainerAutoParam.MemoryLimit?
        public var skills: [Microsoft.Azure.OpenAI.ContainerSkill]?
        public var networkPolicy: Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam?

        public init(
            fileIds: [String]? = nil,
            memoryLimit: Microsoft.Azure.OpenAI.ContainerAutoParam.MemoryLimit? = nil,
            skills: [Microsoft.Azure.OpenAI.ContainerSkill]? = nil,
            networkPolicy: Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam? = nil
        ) {
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.skills = skills
            self.networkPolicy = networkPolicy
            self.type = .containerAuto
        }

        private init(
            type: Microsoft.Azure.OpenAI.ContainerAutoParam.TypeValue,
            fileIds: [String]?,
            memoryLimit: Microsoft.Azure.OpenAI.ContainerAutoParam.MemoryLimit?,
            skills: [Microsoft.Azure.OpenAI.ContainerSkill]?,
            networkPolicy: Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam?
        ) {
            self.type = type
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.skills = skills
            self.networkPolicy = networkPolicy
        }
    }
}

extension Microsoft.Azure.OpenAI.ContainerAutoParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ContainerAutoParam.MemoryLimit {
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

extension Microsoft.Azure.OpenAI.ContainerAutoParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerAuto = "container_auto"
    }
}

extension Microsoft.Azure.OpenAI.ContainerAutoParam {
    public enum MemoryLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1G
        case _4G
        case _16G
        case _64G
        case other(String)
    }
}
