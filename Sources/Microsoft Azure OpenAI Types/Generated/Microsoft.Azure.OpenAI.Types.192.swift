public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemResourceInputMessage: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ItemResourceInputMessage.TypeValue
        public var role: Microsoft.Azure.OpenAI.ItemResourceInputMessage.Role
        public var content: [Microsoft.Azure.OpenAI.InputContent]
        public var id: String
        public var status: Microsoft.Azure.OpenAI.ItemResourceInputMessage.Status?

        public init(
            role: Microsoft.Azure.OpenAI.ItemResourceInputMessage.Role,
            content: [Microsoft.Azure.OpenAI.InputContent],
            id: String,
            status: Microsoft.Azure.OpenAI.ItemResourceInputMessage.Status? = nil
        ) {
            self.role = role
            self.content = content
            self.id = id
            self.status = status
            self.type = .message
        }

        private init(
            type: Microsoft.Azure.OpenAI.ItemResourceInputMessage.TypeValue,
            role: Microsoft.Azure.OpenAI.ItemResourceInputMessage.Role,
            content: [Microsoft.Azure.OpenAI.InputContent],
            id: String,
            status: Microsoft.Azure.OpenAI.ItemResourceInputMessage.Status?
        ) {
            self.type = type
            self.role = role
            self.content = content
            self.id = id
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.ItemResourceInputMessage.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ItemResourceInputMessage.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "system": .system
            case "developer": .developer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .system: "system"
        case .developer: "developer"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ItemResourceInputMessage.Status {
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

extension Microsoft.Azure.OpenAI.ItemResourceInputMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}

extension Microsoft.Azure.OpenAI.ItemResourceInputMessage {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case system
        case developer
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ItemResourceInputMessage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
