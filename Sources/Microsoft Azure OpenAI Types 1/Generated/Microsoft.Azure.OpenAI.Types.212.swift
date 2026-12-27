public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseRefusalDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseRefusalDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var refusal: String
        public var sequenceNumber: Int64

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, refusal: String, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.refusal = refusal
            self.sequenceNumber = sequenceNumber
            self.type = .responseRefusalDone
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseRefusalDoneEvent.TypeValue, itemId: String, outputIndex: Int64, contentIndex: Int64, refusal: String, sequenceNumber: Int64) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.refusal = refusal
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseRefusalDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseRefusalDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseRefusalDone = "response.refusal.done"
    }
}
