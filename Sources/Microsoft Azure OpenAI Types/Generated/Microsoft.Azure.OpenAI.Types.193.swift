public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemResourceOutputMessage: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Microsoft.Azure.OpenAI.ItemResourceOutputMessage.TypeValue
        public let role: Microsoft.Azure.OpenAI.ItemResourceOutputMessage.Role
        public var content: [Microsoft.Azure.OpenAI.OutputMessageContent]
        public var status: Microsoft.Azure.OpenAI.ItemResourceOutputMessage.Status
        public var phase: Microsoft.Azure.OpenAI.ItemResourceOutputMessage.Phase?

        public init(
            id: String,
            content: [Microsoft.Azure.OpenAI.OutputMessageContent],
            status: Microsoft.Azure.OpenAI.ItemResourceOutputMessage.Status,
            phase: Microsoft.Azure.OpenAI.ItemResourceOutputMessage.Phase? = nil
        ) {
            self.id = id
            self.content = content
            self.status = status
            self.phase = phase
            self.type = .outputMessage
            self.role = .assistant
        }

        private init(
            id: String,
            type: Microsoft.Azure.OpenAI.ItemResourceOutputMessage.TypeValue,
            role: Microsoft.Azure.OpenAI.ItemResourceOutputMessage.Role,
            content: [Microsoft.Azure.OpenAI.OutputMessageContent],
            status: Microsoft.Azure.OpenAI.ItemResourceOutputMessage.Status,
            phase: Microsoft.Azure.OpenAI.ItemResourceOutputMessage.Phase?
        ) {
            self.id = id
            self.type = type
            self.role = role
            self.content = content
            self.status = status
            self.phase = phase
        }
    }
}

extension Microsoft.Azure.OpenAI.ItemResourceOutputMessage.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ItemResourceOutputMessage.Role {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ItemResourceOutputMessage.Phase {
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

extension Microsoft.Azure.OpenAI.ItemResourceOutputMessage.Status {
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

extension Microsoft.Azure.OpenAI.ItemResourceOutputMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outputMessage = "output_message"
    }
}

extension Microsoft.Azure.OpenAI.ItemResourceOutputMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension Microsoft.Azure.OpenAI.ItemResourceOutputMessage {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case commentary
        case finalAnswer
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.ItemResourceOutputMessage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
