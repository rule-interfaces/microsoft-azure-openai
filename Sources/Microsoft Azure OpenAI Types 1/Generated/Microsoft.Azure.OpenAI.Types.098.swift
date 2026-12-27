public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputItemMcpApprovalResponse: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.InputItemMcpApprovalResponse.TypeValue
        public var approvalRequestId: String
        public var approve: Bool
        public var id: String?
        public var reason: String?

        public init(approvalRequestId: String, approve: Bool, id: String? = nil, reason: String? = nil) {
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.id = id
            self.reason = reason
            self.type = .mcpApprovalResponse
        }

        private init(type: Microsoft.Azure.OpenAI.InputItemMcpApprovalResponse.TypeValue, approvalRequestId: String, approve: Bool, id: String?, reason: String?) {
            self.type = type
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.id = id
            self.reason = reason
        }
    }
}

extension Microsoft.Azure.OpenAI.InputItemMcpApprovalResponse.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InputItemMcpApprovalResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpApprovalResponse = "mcp_approval_response"
    }
}
