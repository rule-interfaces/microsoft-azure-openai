public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Microsoft.Azure.OpenAI.VectorStoreObject.Object
        public var createdAt: Int64
        public var name: String
        public var usageBytes: Int64
        public var fileCounts: Microsoft.Azure.OpenAI.VectorStoreObjectFileCounts
        public var status: Microsoft.Azure.OpenAI.VectorStoreObject.Status
        public var expiresAfter: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter?
        public var expiresAt: Int64?
        public var lastActiveAt: Int64?
        public var metadata: JSON?
        public var lastUsedAt: Int64?

        public init(
            id: String,
            createdAt: Int64,
            name: String,
            usageBytes: Int64,
            fileCounts: Microsoft.Azure.OpenAI.VectorStoreObjectFileCounts,
            status: Microsoft.Azure.OpenAI.VectorStoreObject.Status,
            expiresAfter: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter? = nil,
            expiresAt: Int64? = nil,
            lastActiveAt: Int64? = nil,
            metadata: JSON? = nil,
            lastUsedAt: Int64? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.usageBytes = usageBytes
            self.fileCounts = fileCounts
            self.status = status
            self.expiresAfter = expiresAfter
            self.expiresAt = expiresAt
            self.lastActiveAt = lastActiveAt
            self.metadata = metadata
            self.lastUsedAt = lastUsedAt
            self.object = .vectorStore
        }

        private init(
            id: String,
            object: Microsoft.Azure.OpenAI.VectorStoreObject.Object,
            createdAt: Int64,
            name: String,
            usageBytes: Int64,
            fileCounts: Microsoft.Azure.OpenAI.VectorStoreObjectFileCounts,
            status: Microsoft.Azure.OpenAI.VectorStoreObject.Status,
            expiresAfter: Microsoft.Azure.OpenAI.VectorStoreExpirationAfter?,
            expiresAt: Int64?,
            lastActiveAt: Int64?,
            metadata: JSON?,
            lastUsedAt: Int64?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.name = name
            self.usageBytes = usageBytes
            self.fileCounts = fileCounts
            self.status = status
            self.expiresAfter = expiresAfter
            self.expiresAt = expiresAt
            self.lastActiveAt = lastActiveAt
            self.metadata = metadata
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreObject.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.VectorStoreObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "expired": .expired
            case "in_progress": .inProgress
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .expired: "expired"
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vectorStore = "vector_store"
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case expired
        case inProgress
        case completed
        case other(String)
    }
}
