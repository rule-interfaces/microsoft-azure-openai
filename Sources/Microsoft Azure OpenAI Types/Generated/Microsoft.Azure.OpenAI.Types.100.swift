public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemComputerToolCall: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemComputerToolCall.TypeValue
        public var id: String
        public var callId: String
        public var pendingSafetyChecks: [Microsoft.Azure.OpenAI.ComputerCallSafetyCheckParam]
        public var status: Microsoft.Azure.OpenAI.ConversationItemComputerToolCall.Status
        public var action: Microsoft.Azure.OpenAI.ComputerAction?
        public var actions: [Microsoft.Azure.OpenAI.ComputerAction]?

        public init(
            id: String,
            callId: String,
            pendingSafetyChecks: [Microsoft.Azure.OpenAI.ComputerCallSafetyCheckParam],
            status: Microsoft.Azure.OpenAI.ConversationItemComputerToolCall.Status,
            action: Microsoft.Azure.OpenAI.ComputerAction? = nil,
            actions: [Microsoft.Azure.OpenAI.ComputerAction]? = nil
        ) {
            self.id = id
            self.callId = callId
            self.pendingSafetyChecks = pendingSafetyChecks
            self.status = status
            self.action = action
            self.actions = actions
            self.type = .computerCall
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemComputerToolCall.TypeValue,
            id: String,
            callId: String,
            pendingSafetyChecks: [Microsoft.Azure.OpenAI.ComputerCallSafetyCheckParam],
            status: Microsoft.Azure.OpenAI.ConversationItemComputerToolCall.Status,
            action: Microsoft.Azure.OpenAI.ComputerAction?,
            actions: [Microsoft.Azure.OpenAI.ComputerAction]?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.pendingSafetyChecks = pendingSafetyChecks
            self.status = status
            self.action = action
            self.actions = actions
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemComputerToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemComputerToolCall.Status {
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

extension Microsoft.Azure.OpenAI.ConversationItemComputerToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerCall = "computer_call"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemComputerToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
