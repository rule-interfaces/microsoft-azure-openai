public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Microsoft.Azure.OpenAI.MessageObject.Object
        public var createdAt: Int64
        public var threadId: String
        public var status: Microsoft.Azure.OpenAI.MessageObject.Status
        public var role: Microsoft.Azure.OpenAI.MessageObject.Role
        public var content: [Microsoft.Azure.OpenAI.MessageObjectContent]
        public var incompleteDetails: Microsoft.Azure.OpenAI.MessageObjectIncompleteDetails?
        public var completedAt: Int64?
        public var incompleteAt: Int64?
        public var assistantId: String?
        public var runId: String?
        public var attachments: [Microsoft.Azure.OpenAI.MessageObjectAttachments]?
        public var metadata: JSON?

        public init(
            id: String,
            createdAt: Int64,
            threadId: String,
            status: Microsoft.Azure.OpenAI.MessageObject.Status,
            role: Microsoft.Azure.OpenAI.MessageObject.Role,
            content: [Microsoft.Azure.OpenAI.MessageObjectContent],
            incompleteDetails: Microsoft.Azure.OpenAI.MessageObjectIncompleteDetails? = nil,
            completedAt: Int64? = nil,
            incompleteAt: Int64? = nil,
            assistantId: String? = nil,
            runId: String? = nil,
            attachments: [Microsoft.Azure.OpenAI.MessageObjectAttachments]? = nil,
            metadata: JSON? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.threadId = threadId
            self.status = status
            self.role = role
            self.content = content
            self.incompleteDetails = incompleteDetails
            self.completedAt = completedAt
            self.incompleteAt = incompleteAt
            self.assistantId = assistantId
            self.runId = runId
            self.attachments = attachments
            self.metadata = metadata
            self.object = .threadMessage
        }

        private init(
            id: String,
            object: Microsoft.Azure.OpenAI.MessageObject.Object,
            createdAt: Int64,
            threadId: String,
            status: Microsoft.Azure.OpenAI.MessageObject.Status,
            role: Microsoft.Azure.OpenAI.MessageObject.Role,
            content: [Microsoft.Azure.OpenAI.MessageObjectContent],
            incompleteDetails: Microsoft.Azure.OpenAI.MessageObjectIncompleteDetails?,
            completedAt: Int64?,
            incompleteAt: Int64?,
            assistantId: String?,
            runId: String?,
            attachments: [Microsoft.Azure.OpenAI.MessageObjectAttachments]?,
            metadata: JSON?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.threadId = threadId
            self.status = status
            self.role = role
            self.content = content
            self.incompleteDetails = incompleteDetails
            self.completedAt = completedAt
            self.incompleteAt = incompleteAt
            self.assistantId = assistantId
            self.runId = runId
            self.attachments = attachments
            self.metadata = metadata
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageObject.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.MessageObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "incomplete": .incomplete
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .incomplete: "incomplete"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageObject.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessage = "thread.message"
    }
}

extension Microsoft.Azure.OpenAI.MessageObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case incomplete
        case completed
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.MessageObject {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case other(String)
    }
}
