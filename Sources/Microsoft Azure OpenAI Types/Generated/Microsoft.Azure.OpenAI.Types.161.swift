public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseTextDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseTextDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var text: String
        public var sequenceNumber: Int64
        public var logprobs: [Microsoft.Azure.OpenAI.ResponseLogProb]

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, text: String, sequenceNumber: Int64, logprobs: [Microsoft.Azure.OpenAI.ResponseLogProb]) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.text = text
            self.sequenceNumber = sequenceNumber
            self.logprobs = logprobs
            self.type = .responseOutputTextDone
        }

        private init(
            type: Microsoft.Azure.OpenAI.ResponseTextDoneEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            text: String,
            sequenceNumber: Int64,
            logprobs: [Microsoft.Azure.OpenAI.ResponseLogProb]
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.text = text
            self.sequenceNumber = sequenceNumber
            self.logprobs = logprobs
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseTextDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseTextDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputTextDone = "response.output_text.done"
    }
}
