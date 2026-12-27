public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemFunctionToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCall.TypeValue
        public var callId: String
        public var name: String
        public var arguments: String
        public var namespace: String?
        public var status: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCall.Status?

        public init(id: String, callId: String, name: String, arguments: String, namespace: String? = nil, status: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCall.Status? = nil) {
            self.id = id
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.namespace = namespace
            self.status = status
            self.type = .functionCall
        }

        private init(
            id: String,
            type: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCall.TypeValue,
            callId: String,
            name: String,
            arguments: String,
            namespace: String?,
            status: Microsoft.Azure.OpenAI.ConversationItemFunctionToolCall.Status?
        ) {
            self.id = id
            self.type = type
            self.callId = callId
            self.name = name
            self.arguments = arguments
            self.namespace = namespace
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionToolCall.Status {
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

extension Microsoft.Azure.OpenAI.ConversationItemFunctionToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
