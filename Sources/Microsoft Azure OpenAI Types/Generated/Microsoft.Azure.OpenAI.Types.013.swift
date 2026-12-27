public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var name: String
        public var createdAt: Int64
        public var status: String
        public var lastActiveAt: Int64?
        public var expiresAfter: Microsoft.Azure.OpenAI.ContainerResourceExpiresAfter?
        public var memoryLimit: Microsoft.Azure.OpenAI.ContainerResource.MemoryLimit?
        public var networkPolicy: Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam?

        public init(
            id: String,
            object: String,
            name: String,
            createdAt: Int64,
            status: String,
            lastActiveAt: Int64? = nil,
            expiresAfter: Microsoft.Azure.OpenAI.ContainerResourceExpiresAfter? = nil,
            memoryLimit: Microsoft.Azure.OpenAI.ContainerResource.MemoryLimit? = nil,
            networkPolicy: Microsoft.Azure.OpenAI.ContainerNetworkPolicyParam? = nil
        ) {
            self.id = id
            self.object = object
            self.name = name
            self.createdAt = createdAt
            self.status = status
            self.lastActiveAt = lastActiveAt
            self.expiresAfter = expiresAfter
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
        }
    }
}

extension Microsoft.Azure.OpenAI.ContainerResource.MemoryLimit {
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

extension Microsoft.Azure.OpenAI.ContainerResource {
    public enum MemoryLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1G
        case _4G
        case _16G
        case _64G
        case other(String)
    }
}
