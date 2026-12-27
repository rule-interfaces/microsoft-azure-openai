public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseTextDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseTextDeltaEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var delta: String
        public var sequenceNumber: Int64
        public var logprobs: [Microsoft.Azure.OpenAI.ResponseLogProb]

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, delta: String, sequenceNumber: Int64, logprobs: [Microsoft.Azure.OpenAI.ResponseLogProb]) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.logprobs = logprobs
            self.type = .responseOutputTextDelta
        }

        private init(
            type: Microsoft.Azure.OpenAI.ResponseTextDeltaEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            delta: String,
            sequenceNumber: Int64,
            logprobs: [Microsoft.Azure.OpenAI.ResponseLogProb]
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.logprobs = logprobs
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseTextDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseTextDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputTextDelta = "response.output_text.delta"
    }
}
