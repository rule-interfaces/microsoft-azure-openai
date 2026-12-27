public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemLocalShellToolCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCallOutput.TypeValue
        public var id: String
        public var output: String
        public var status: Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCallOutput.Status?

        public init(id: String, output: String, status: Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCallOutput.Status? = nil) {
            self.id = id
            self.output = output
            self.status = status
            self.type = .localShellCallOutput
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCallOutput.TypeValue,
            id: String,
            output: String,
            status: Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCallOutput.Status?
        ) {
            self.type = type
            self.id = id
            self.output = output
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCallOutput.Status {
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

extension Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case localShellCallOutput = "local_shell_call_output"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
