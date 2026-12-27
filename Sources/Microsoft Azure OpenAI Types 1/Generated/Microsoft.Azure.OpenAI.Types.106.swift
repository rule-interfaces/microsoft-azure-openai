public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemReasoningItem: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemReasoningItem.TypeValue
        public var id: String
        public var summary: [Microsoft.Azure.OpenAI.SummaryTextContent]
        public var encryptedContent: String?
        public var content: [Microsoft.Azure.OpenAI.ReasoningTextContent]?
        public var status: Microsoft.Azure.OpenAI.ConversationItemReasoningItem.Status?

        public init(
            id: String,
            summary: [Microsoft.Azure.OpenAI.SummaryTextContent],
            encryptedContent: String? = nil,
            content: [Microsoft.Azure.OpenAI.ReasoningTextContent]? = nil,
            status: Microsoft.Azure.OpenAI.ConversationItemReasoningItem.Status? = nil
        ) {
            self.id = id
            self.summary = summary
            self.encryptedContent = encryptedContent
            self.content = content
            self.status = status
            self.type = .reasoning
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemReasoningItem.TypeValue,
            id: String,
            summary: [Microsoft.Azure.OpenAI.SummaryTextContent],
            encryptedContent: String?,
            content: [Microsoft.Azure.OpenAI.ReasoningTextContent]?,
            status: Microsoft.Azure.OpenAI.ConversationItemReasoningItem.Status?
        ) {
            self.type = type
            self.id = id
            self.summary = summary
            self.encryptedContent = encryptedContent
            self.content = content
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemReasoningItem.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemReasoningItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemReasoningItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoning
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemReasoningItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
