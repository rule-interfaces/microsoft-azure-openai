public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemImageGenToolCall: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemImageGenToolCall.TypeValue
        public var id: String
        public var status: Microsoft.Azure.OpenAI.ConversationItemImageGenToolCall.Status
        public var result: String?

        public init(id: String, status: Microsoft.Azure.OpenAI.ConversationItemImageGenToolCall.Status, result: String? = nil) {
            self.id = id
            self.status = status
            self.result = result
            self.type = .imageGenerationCall
        }

        private init(type: Microsoft.Azure.OpenAI.ConversationItemImageGenToolCall.TypeValue, id: String, status: Microsoft.Azure.OpenAI.ConversationItemImageGenToolCall.Status, result: String?) {
            self.type = type
            self.id = id
            self.status = status
            self.result = result
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemImageGenToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemImageGenToolCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "generating": .generating
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .generating: "generating"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemImageGenToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageGenerationCall = "image_generation_call"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemImageGenToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case generating
        case failed
        case other(String)
    }
}
