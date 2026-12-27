public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemMcpToolCall: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemMcpToolCall.TypeValue
        public var id: String
        public var serverLabel: String
        public var name: String
        public var arguments: String
        public var output: String?
        public var error: Microsoft.Azure.OpenAI.RealtimeMCPError?
        public var status: Microsoft.Azure.OpenAI.ConversationItemMcpToolCall.Status?
        public var approvalRequestId: String?

        public init(
            id: String,
            serverLabel: String,
            name: String,
            arguments: String,
            output: String? = nil,
            error: Microsoft.Azure.OpenAI.RealtimeMCPError? = nil,
            status: Microsoft.Azure.OpenAI.ConversationItemMcpToolCall.Status? = nil,
            approvalRequestId: String? = nil
        ) {
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.output = output
            self.error = error
            self.status = status
            self.approvalRequestId = approvalRequestId
            self.type = .mcpCall
        }

        private init(
            type: Microsoft.Azure.OpenAI.ConversationItemMcpToolCall.TypeValue,
            id: String,
            serverLabel: String,
            name: String,
            arguments: String,
            output: String?,
            error: Microsoft.Azure.OpenAI.RealtimeMCPError?,
            status: Microsoft.Azure.OpenAI.ConversationItemMcpToolCall.Status?,
            approvalRequestId: String?
        ) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.output = output
            self.error = error
            self.status = status
            self.approvalRequestId = approvalRequestId
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemMcpToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemMcpToolCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            case "calling": .calling
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .calling: "calling"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemMcpToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpCall = "mcp_call"
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemMcpToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case calling
        case failed
        case other(String)
    }
}
