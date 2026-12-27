public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EasyInputMessage: Hashable, Sendable, JSON.Coded {
        public var role: Microsoft.Azure.OpenAI.EasyInputMessage.Role
        public var content: Microsoft.Azure.OpenAI.EasyInputMessage.Content
        public let type: Microsoft.Azure.OpenAI.EasyInputMessage.TypeValue
        public var phase: Microsoft.Azure.OpenAI.EasyInputMessage.Phase?
        public var status: Microsoft.Azure.OpenAI.EasyInputMessage.Status?

        public init(
            role: Microsoft.Azure.OpenAI.EasyInputMessage.Role,
            content: Microsoft.Azure.OpenAI.EasyInputMessage.Content,
            phase: Microsoft.Azure.OpenAI.EasyInputMessage.Phase? = nil,
            status: Microsoft.Azure.OpenAI.EasyInputMessage.Status? = nil
        ) {
            self.role = role
            self.content = content
            self.phase = phase
            self.status = status
            self.type = .message
        }

        private init(
            role: Microsoft.Azure.OpenAI.EasyInputMessage.Role,
            content: Microsoft.Azure.OpenAI.EasyInputMessage.Content,
            type: Microsoft.Azure.OpenAI.EasyInputMessage.TypeValue,
            phase: Microsoft.Azure.OpenAI.EasyInputMessage.Phase?,
            status: Microsoft.Azure.OpenAI.EasyInputMessage.Status?
        ) {
            self.role = role
            self.content = content
            self.type = type
            self.phase = phase
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.EasyInputMessage.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            case "system": .system
            case "developer": .developer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .system: "system"
        case .developer: "developer"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.EasyInputMessage.Content {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.InputContent.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.InputContent.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.EasyInputMessage.Phase {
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

extension Microsoft.Azure.OpenAI.EasyInputMessage.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.EasyInputMessage.Status {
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

extension Microsoft.Azure.OpenAI.EasyInputMessage {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case system
        case developer
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.EasyInputMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.InputContent])
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.EasyInputMessage {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentary
        case finalAnswer
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.EasyInputMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension Microsoft.Azure.OpenAI.EasyInputMessage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
