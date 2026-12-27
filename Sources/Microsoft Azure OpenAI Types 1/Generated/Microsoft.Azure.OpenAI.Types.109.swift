public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemLocalShellToolCall: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCall.TypeValue
        public var id: String
        public var callId: String
        public var action: Microsoft.Azure.OpenAI.LocalShellExecAction
        public var status: Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCall.Status

        public init(id: String, callId: String, action: Microsoft.Azure.OpenAI.LocalShellExecAction, status: Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCall.Status) {
            self.id = id
            self.callId = callId
            self.action = action
            self.status = status
            self.type = .localShellCall
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCall.TypeValue,
            id: String,
            callId: String,
            action: Microsoft.Azure.OpenAI.LocalShellExecAction,
            status: Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCall.Status
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.action = action
            self.status = status
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCall.Status {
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

extension Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case localShellCall = "local_shell_call"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemLocalShellToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
