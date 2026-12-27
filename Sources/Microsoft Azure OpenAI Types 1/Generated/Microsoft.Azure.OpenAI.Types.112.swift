public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemMcpApprovalRequest: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemMcpApprovalRequest.TypeValue
        public var id: String
        public var serverLabel: String
        public var name: String
        public var arguments: String

        public init(id: String, serverLabel: String, name: String, arguments: String) {
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
            self.type = .mcpApprovalRequest
        }

        private init(type: Microsoft.Azure.OpenAI.ConversationItemMcpApprovalRequest.TypeValue, id: String, serverLabel: String, name: String, arguments: String) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.name = name
            self.arguments = arguments
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemMcpApprovalRequest.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemMcpApprovalRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpApprovalRequest = "mcp_approval_request"
    }
}
