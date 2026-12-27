public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreFileBatchObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.Object
        public var createdAt: Int64
        public var vectorStoreId: String
        public var status: Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.Status
        public var fileCounts: Microsoft.Azure.OpenAI.VectorStoreFileBatchObjectFileCounts

        public init(
            id: String,
            createdAt: Int64,
            vectorStoreId: String,
            status: Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.Status,
            fileCounts: Microsoft.Azure.OpenAI.VectorStoreFileBatchObjectFileCounts
        ) {
            self.id = id
            self.createdAt = createdAt
            self.vectorStoreId = vectorStoreId
            self.status = status
            self.fileCounts = fileCounts
            self.object = .vectorStoreFilesBatch
        }

        private init(
            id: String,
            object: Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.Object,
            createdAt: Int64,
            vectorStoreId: String,
            status: Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.Status,
            fileCounts: Microsoft.Azure.OpenAI.VectorStoreFileBatchObjectFileCounts
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.vectorStoreId = vectorStoreId
            self.status = status
            self.fileCounts = fileCounts
        }
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.VectorStoreFileBatchObject.Status {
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

extension Microsoft.Azure.OpenAI.VectorStoreFileBatchObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vectorStoreFilesBatch = "vector_store.files_batch"
    }
}

extension Microsoft.Azure.OpenAI.VectorStoreFileBatchObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case cancelled
        case failed
        case other(String)
    }
}
