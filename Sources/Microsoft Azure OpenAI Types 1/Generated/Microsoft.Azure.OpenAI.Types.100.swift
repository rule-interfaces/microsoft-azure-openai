public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolApprovalResponse: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ToolApprovalResponse.TypeValue
        public var approvalRequestId: String
        public var approve: Bool

        public init(approvalRequestId: String, approve: Bool) {
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.type = .toolApprovalResponse
        }

        private init(type: Microsoft.Azure.OpenAI.ToolApprovalResponse.TypeValue, approvalRequestId: String, approve: Bool) {
            self.type = type
            self.approvalRequestId = approvalRequestId
            self.approve = approve
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolApprovalResponse.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ToolApprovalResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolApprovalResponse = "tool_approval_response"
    }
}
