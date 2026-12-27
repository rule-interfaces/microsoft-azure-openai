public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Batch: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Microsoft.Azure.OpenAI.Batch.Object
        public var endpoint: String
        public var completionWindow: String
        public var status: Microsoft.Azure.OpenAI.Batch.Status
        public var createdAt: Int64
        public var model: String?
        public var errors: Microsoft.Azure.OpenAI.BatchErrors?
        public var outputFileId: String?
        public var errorFileId: String?
        public var inProgressAt: Int64?
        public var expiresAt: Int64?
        public var finalizingAt: Int64?
        public var completedAt: Int64?
        public var failedAt: Int64?
        public var expiredAt: Int64?
        public var cancellingAt: Int64?
        public var cancelledAt: Int64?
        public var requestCounts: Microsoft.Azure.OpenAI.BatchRequestCounts?
        public var usage: Microsoft.Azure.OpenAI.BatchUsage?
        public var metadata: JSON?
        public var inputFileId: String?

        public init(
            id: String,
            endpoint: String,
            completionWindow: String,
            status: Microsoft.Azure.OpenAI.Batch.Status,
            createdAt: Int64,
            model: String? = nil,
            errors: Microsoft.Azure.OpenAI.BatchErrors? = nil,
            outputFileId: String? = nil,
            errorFileId: String? = nil,
            inProgressAt: Int64? = nil,
            expiresAt: Int64? = nil,
            finalizingAt: Int64? = nil,
            completedAt: Int64? = nil,
            failedAt: Int64? = nil,
            expiredAt: Int64? = nil,
            cancellingAt: Int64? = nil,
            cancelledAt: Int64? = nil,
            requestCounts: Microsoft.Azure.OpenAI.BatchRequestCounts? = nil,
            usage: Microsoft.Azure.OpenAI.BatchUsage? = nil,
            metadata: JSON? = nil,
            inputFileId: String? = nil
        ) {
            self.id = id
            self.endpoint = endpoint
            self.completionWindow = completionWindow
            self.status = status
            self.createdAt = createdAt
            self.model = model
            self.errors = errors
            self.outputFileId = outputFileId
            self.errorFileId = errorFileId
            self.inProgressAt = inProgressAt
            self.expiresAt = expiresAt
            self.finalizingAt = finalizingAt
            self.completedAt = completedAt
            self.failedAt = failedAt
            self.expiredAt = expiredAt
            self.cancellingAt = cancellingAt
            self.cancelledAt = cancelledAt
            self.requestCounts = requestCounts
            self.usage = usage
            self.metadata = metadata
            self.inputFileId = inputFileId
            self.object = .batch
        }

        private init(
            id: String,
            object: Microsoft.Azure.OpenAI.Batch.Object,
            endpoint: String,
            completionWindow: String,
            status: Microsoft.Azure.OpenAI.Batch.Status,
            createdAt: Int64,
            model: String?,
            errors: Microsoft.Azure.OpenAI.BatchErrors?,
            outputFileId: String?,
            errorFileId: String?,
            inProgressAt: Int64?,
            expiresAt: Int64?,
            finalizingAt: Int64?,
            completedAt: Int64?,
            failedAt: Int64?,
            expiredAt: Int64?,
            cancellingAt: Int64?,
            cancelledAt: Int64?,
            requestCounts: Microsoft.Azure.OpenAI.BatchRequestCounts?,
            usage: Microsoft.Azure.OpenAI.BatchUsage?,
            metadata: JSON?,
            inputFileId: String?
        ) {
            self.id = id
            self.object = object
            self.endpoint = endpoint
            self.completionWindow = completionWindow
            self.status = status
            self.createdAt = createdAt
            self.model = model
            self.errors = errors
            self.outputFileId = outputFileId
            self.errorFileId = errorFileId
            self.inProgressAt = inProgressAt
            self.expiresAt = expiresAt
            self.finalizingAt = finalizingAt
            self.completedAt = completedAt
            self.failedAt = failedAt
            self.expiredAt = expiredAt
            self.cancellingAt = cancellingAt
            self.cancelledAt = cancelledAt
            self.requestCounts = requestCounts
            self.usage = usage
            self.metadata = metadata
            self.inputFileId = inputFileId
        }
    }
}

extension Microsoft.Azure.OpenAI.Batch.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.Batch.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "validating": .validating
            case "failed": .failed
            case "in_progress": .inProgress
            case "finalizing": .finalizing
            case "completed": .completed
            case "expired": .expired
            case "cancelling": .cancelling
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .validating: "validating"
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .finalizing: "finalizing"
        case .completed: "completed"
        case .expired: "expired"
        case .cancelling: "cancelling"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.Batch {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batch
    }
}

extension Microsoft.Azure.OpenAI.Batch {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case validating
        case failed
        case inProgress
        case finalizing
        case completed
        case expired
        case cancelling
        case cancelled
        case other(String)
    }
}
