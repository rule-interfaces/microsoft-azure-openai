public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseReasoningTextDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseReasoningTextDeltaEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var delta: String
        public var sequenceNumber: Int64

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, delta: String, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.type = .responseReasoningTextDelta
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseReasoningTextDeltaEvent.TypeValue, itemId: String, outputIndex: Int64, contentIndex: Int64, delta: String, sequenceNumber: Int64) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseReasoningTextDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseReasoningTextDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningTextDelta = "response.reasoning_text.delta"
    }
}
