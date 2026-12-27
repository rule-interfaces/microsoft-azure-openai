public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseMCPCallInProgressEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseMCPCallInProgressEvent.TypeValue
        public var sequenceNumber: Int64
        public var outputIndex: Int64
        public var itemId: String

        public init(sequenceNumber: Int64, outputIndex: Int64, itemId: String) {
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.type = .responseMcpCallInProgress
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseMCPCallInProgressEvent.TypeValue, sequenceNumber: Int64, outputIndex: Int64, itemId: String) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseMCPCallInProgressEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseMCPCallInProgressEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseMcpCallInProgress = "response.mcp_call.in_progress"
    }
}
