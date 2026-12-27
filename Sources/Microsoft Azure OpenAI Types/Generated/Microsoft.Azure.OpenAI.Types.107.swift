public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemCustomToolCallOutputResource: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.TypeValue
        public var callId: String
        public var output: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.Output
        public var status: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.Status
        public var id: String?
        public var createdBy: String?

        public init(
            callId: String,
            output: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.Output,
            status: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.Status,
            id: String? = nil,
            createdBy: String? = nil
        ) {
            self.callId = callId
            self.output = output
            self.status = status
            self.id = id
            self.createdBy = createdBy
            self.type = .customToolCallOutput
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.TypeValue,
            callId: String,
            output: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.Output,
            status: Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.Status,
            id: String?,
            createdBy: String?
        ) {
            self.type = type
            self.callId = callId
            self.output = output
            self.status = status
            self.id = id
            self.createdBy = createdBy
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.Output {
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

extension Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource.Status {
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

extension Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCallOutput = "custom_tool_call_output"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutput])
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemCustomToolCallOutputResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
