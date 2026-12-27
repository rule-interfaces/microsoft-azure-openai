public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemFunctionToolCallOutput: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.TypeValue
        public var callId: String
        public var output: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.Output
        public var status: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.Status?

        public init(
            id: String,
            callId: String,
            output: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.Output,
            status: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.Status? = nil
        ) {
            self.id = id
            self.callId = callId
            self.output = output
            self.status = status
            self.type = .functionCallOutput
        }

        private init(
            id: String,
            type: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.TypeValue,
            callId: String,
            output: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.Output,
            status: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.Status?
        ) {
            self.id = id
            self.type = type
            self.callId = callId
            self.output = output
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.Output {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutput.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutput.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput.Status {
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

extension Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutput])
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionToolCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
