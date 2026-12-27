public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreFileObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Microsoft.Azure.OpenAI.VectorStoreFileObject.Object
        public var usageBytes: Int64
        public var createdAt: Int64
        public var vectorStoreId: String
        public var status: Microsoft.Azure.OpenAI.VectorStoreFileObject.Status
        public var lastError: Microsoft.Azure.OpenAI.VectorStoreFileObjectLastError?
        public var attributes: JSON?
        public var chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyResponse?

        public init(
            id: String,
            usageBytes: Int64,
            createdAt: Int64,
            vectorStoreId: String,
            status: Microsoft.Azure.OpenAI.VectorStoreFileObject.Status,
            lastError: Microsoft.Azure.OpenAI.VectorStoreFileObjectLastError? = nil,
            attributes: JSON? = nil,
            chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyResponse? = nil
        ) {
            self.id = id
            self.usageBytes = usageBytes
            self.createdAt = createdAt
            self.vectorStoreId = vectorStoreId
            self.status = status
            self.lastError = lastError
            self.attributes = attributes
            self.chunkingStrategy = chunkingStrategy
            self.object = .vectorStoreFile
        }

        private init(
            id: String,
            object: Microsoft.Azure.OpenAI.VectorStoreFileObject.Object,
            usageBytes: Int64,
            createdAt: Int64,
            vectorStoreId: String,
            status: Microsoft.Azure.OpenAI.VectorStoreFileObject.Status,
            lastError: Microsoft.Azure.OpenAI.VectorStoreFileObjectLastError?,
            attributes: JSON?,
            chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyResponse?
        ) {
            self.id = id
            self.object = object
            self.usageBytes = usageBytes
            self.createdAt = createdAt
            self.vectorStoreId = vectorStoreId
            self.status = status
            self.lastError = lastError
            self.attributes = attributes
            self.chunkingStrategy = chunkingStrategy
        }
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreFileObject.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.VectorStoreFileObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "cancelled": .cancelled
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .cancelled: "cancelled"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreFileObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vectorStoreFile = "vector_store.file"
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreFileObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case cancelled
        case failed
        case other(String)
    }
}
