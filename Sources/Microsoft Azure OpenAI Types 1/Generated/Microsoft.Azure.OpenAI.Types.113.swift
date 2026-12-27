public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemMcpApprovalResponseResource: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemMcpApprovalResponseResource.TypeValue
        public var id: String
        public var approvalRequestId: String
        public var approve: Bool
        public var reason: String?

        public init(id: String, approvalRequestId: String, approve: Bool, reason: String? = nil) {
            self.id = id
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.reason = reason
            self.type = .mcpApprovalResponse
        }

        private init(type: Microsoft.Azure.OpenAI.ConversationItemMcpApprovalResponseResource.TypeValue, id: String, approvalRequestId: String, approve: Bool, reason: String?) {
            self.type = type
            self.id = id
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.reason = reason
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemMcpApprovalResponseResource.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemMcpApprovalResponseResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpApprovalResponse = "mcp_approval_response"
    }
}
