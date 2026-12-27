public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIFile: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var bytes: Int64
        public var createdAt: Int64
        public var filename: String
        public let object: Microsoft.Azure.OpenAI.OpenAIFile.Object
        public var purpose: Microsoft.Azure.OpenAI.OpenAIFile.Purpose
        public var status: Microsoft.Azure.OpenAI.OpenAIFile.Status
        public var expiresAt: Int64?
        public var statusDetails: String?

        public init(
            id: String,
            bytes: Int64,
            createdAt: Int64,
            filename: String,
            purpose: Microsoft.Azure.OpenAI.OpenAIFile.Purpose,
            status: Microsoft.Azure.OpenAI.OpenAIFile.Status,
            expiresAt: Int64? = nil,
            statusDetails: String? = nil
        ) {
            self.id = id
            self.bytes = bytes
            self.createdAt = createdAt
            self.filename = filename
            self.purpose = purpose
            self.status = status
            self.expiresAt = expiresAt
            self.statusDetails = statusDetails
            self.object = .file
        }

        private init(
            id: String,
            bytes: Int64,
            createdAt: Int64,
            filename: String,
            object: Microsoft.Azure.OpenAI.OpenAIFile.Object,
            purpose: Microsoft.Azure.OpenAI.OpenAIFile.Purpose,
            status: Microsoft.Azure.OpenAI.OpenAIFile.Status,
            expiresAt: Int64?,
            statusDetails: String?
        ) {
            self.id = id
            self.bytes = bytes
            self.createdAt = createdAt
            self.filename = filename
            self.object = object
            self.purpose = purpose
            self.status = status
            self.expiresAt = expiresAt
            self.statusDetails = statusDetails
        }
    }
}

extension Microsoft.Azure.OpenAI.OpenAIFile.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.OpenAIFile.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "assistants": .assistants
            case "assistants_output": .assistantsOutput
            case "batch": .batch
            case "batch_output": .batchOutput
            case "fine-tune": .fineTune
            case "fine-tune-results": .fineTuneResults
            case "evals": .evals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assistants: "assistants"
        case .assistantsOutput: "assistants_output"
        case .batch: "batch"
        case .batchOutput: "batch_output"
        case .fineTune: "fine-tune"
        case .fineTuneResults: "fine-tune-results"
        case .evals: "evals"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.OpenAIFile.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uploaded": .uploaded
            case "pending": .pending
            case "running": .running
            case "processed": .processed
            case "error": .error
            case "deleting": .deleting
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uploaded: "uploaded"
        case .pending: "pending"
        case .running: "running"
        case .processed: "processed"
        case .error: "error"
        case .deleting: "deleting"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.OpenAIFile {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension Microsoft.Azure.OpenAI.OpenAIFile {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assistants
        case assistantsOutput
        case batch
        case batchOutput
        case fineTune
        case fineTuneResults
        case evals
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.OpenAIFile {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uploaded
        case pending
        case running
        case processed
        case error
        case deleting
        case deleted
        case other(String)
    }
}
