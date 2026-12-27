public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemMessage: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemMessage.TypeValue
        public var id: String
        public var status: Microsoft.Azure.OpenAI.ConversationItemMessage.Status
        public var role: Microsoft.Azure.OpenAI.ConversationItemMessage.Role
        public var content: [Microsoft.Azure.OpenAI.MessageContent]
        public var phase: Microsoft.Azure.OpenAI.ConversationItemMessage.Phase?

        public init(
            id: String,
            status: Microsoft.Azure.OpenAI.ConversationItemMessage.Status,
            role: Microsoft.Azure.OpenAI.ConversationItemMessage.Role,
            content: [Microsoft.Azure.OpenAI.MessageContent],
            phase: Microsoft.Azure.OpenAI.ConversationItemMessage.Phase? = nil
        ) {
            self.id = id
            self.status = status
            self.role = role
            self.content = content
            self.phase = phase
            self.type = .message
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemMessage.TypeValue,
            id: String,
            status: Microsoft.Azure.OpenAI.ConversationItemMessage.Status,
            role: Microsoft.Azure.OpenAI.ConversationItemMessage.Role,
            content: [Microsoft.Azure.OpenAI.MessageContent],
            phase: Microsoft.Azure.OpenAI.ConversationItemMessage.Phase?
        ) {
            self.type = type
            self.id = id
            self.status = status
            self.role = role
            self.content = content
            self.phase = phase
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemMessage.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemMessage.Status {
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

extension Microsoft.Azure.OpenAI.ConversationItemMessage.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "user": .user
            case "assistant": .assistant
            case "system": .system
            case "critic": .critic
            case "discriminator": .discriminator
            case "developer": .developer
            case "tool": .tool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .user: "user"
        case .assistant: "assistant"
        case .system: "system"
        case .critic: "critic"
        case .discriminator: "discriminator"
        case .developer: "developer"
        case .tool: "tool"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemMessage.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "commentary": .commentary
            case "final_answer": .finalAnswer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .commentary: "commentary"
        case .finalAnswer: "final_answer"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemMessage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemMessage {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case user
        case assistant
        case system
        case critic
        case discriminator
        case developer
        case tool
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemMessage {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentary
        case finalAnswer
        case other(String)
    }
}
