public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemFunctionShellCall: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemFunctionShellCall.TypeValue
        public var id: String
        public var callId: String
        public var action: Microsoft.Azure.OpenAI.FunctionShellAction
        public var status: Microsoft.Azure.OpenAI.ConversationItemFunctionShellCall.Status
        public var environment: Microsoft.Azure.OpenAI.FunctionShellCallEnvironment?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            action: Microsoft.Azure.OpenAI.FunctionShellAction,
            status: Microsoft.Azure.OpenAI.ConversationItemFunctionShellCall.Status,
            environment: Microsoft.Azure.OpenAI.FunctionShellCallEnvironment? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.action = action
            self.status = status
            self.environment = environment
            self.createdBy = createdBy
            self.type = .shellCall
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemFunctionShellCall.TypeValue,
            id: String,
            callId: String,
            action: Microsoft.Azure.OpenAI.FunctionShellAction,
            status: Microsoft.Azure.OpenAI.ConversationItemFunctionShellCall.Status,
            environment: Microsoft.Azure.OpenAI.FunctionShellCallEnvironment?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.action = action
            self.status = status
            self.environment = environment
            self.createdBy = createdBy
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionShellCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionShellCall.Status {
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

extension Microsoft.Azure.OpenAI.ConversationItemFunctionShellCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCall = "shell_call"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemFunctionShellCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
