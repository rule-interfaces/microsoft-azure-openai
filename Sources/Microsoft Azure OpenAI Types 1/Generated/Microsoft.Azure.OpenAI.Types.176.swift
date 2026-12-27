public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolApprovalRequest: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Microsoft.Azure.OpenAI.ToolApprovalRequest.TypeValue
        public var callId: String
        public var label: String
        public var name: String
        public var arguments: String

        public init(id: String, callId: String, label: String, name: String, arguments: String) {
            self.id = id
            self.callId = callId
            self.label = label
            self.name = name
            self.arguments = arguments
            self.type = .toolApprovalRequest
        }

        private init(id: String, type: Microsoft.Azure.OpenAI.ToolApprovalRequest.TypeValue, callId: String, label: String, name: String, arguments: String) {
            self.id = id
            self.type = type
            self.callId = callId
            self.label = label
            self.name = name
            self.arguments = arguments
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolApprovalRequest.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ToolApprovalRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolApprovalRequest = "tool_approval_request"
    }
}
