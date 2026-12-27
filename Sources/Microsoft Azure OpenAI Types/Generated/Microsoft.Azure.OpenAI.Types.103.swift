public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemFunctionShellCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemFunctionShellCallOutput.TypeValue
        public var id: String
        public var callId: String
        public var status: Microsoft.Azure.OpenAI.ConversationItemFunctionShellCallOutput.Status
        public var output: [Microsoft.Azure.OpenAI.FunctionShellCallOutputContent]
        public var maxOutputLength: Int64?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            status: Microsoft.Azure.OpenAI.ConversationItemFunctionShellCallOutput.Status,
            output: [Microsoft.Azure.OpenAI.FunctionShellCallOutputContent],
            maxOutputLength: Int64? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.status = status
            self.output = output
            self.maxOutputLength = maxOutputLength
            self.createdBy = createdBy
            self.type = .shellCallOutput
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemFunctionShellCallOutput.TypeValue,
            id: String,
            callId: String,
            status: Microsoft.Azure.OpenAI.ConversationItemFunctionShellCallOutput.Status,
            output: [Microsoft.Azure.OpenAI.FunctionShellCallOutputContent],
            maxOutputLength: Int64?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.status = status
            self.output = output
            self.maxOutputLength = maxOutputLength
            self.createdBy = createdBy
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionShellCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionShellCallOutput.Status {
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

extension Microsoft.Azure.OpenAI.ConversationItemFunctionShellCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCallOutput = "shell_call_output"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionShellCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
