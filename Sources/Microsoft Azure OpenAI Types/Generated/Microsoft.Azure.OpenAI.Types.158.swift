public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseReasoningSummaryPartAddedEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartAddedEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var summaryIndex: Int64
        public var sequenceNumber: Int64
        public var part: Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartAddedEventPart

        public init(itemId: String, outputIndex: Int64, summaryIndex: Int64, sequenceNumber: Int64, part: Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartAddedEventPart) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
            self.type = .responseReasoningSummaryPartAdded
        }

        private init(
            type: Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartAddedEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            summaryIndex: Int64,
            sequenceNumber: Int64,
            part: Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartAddedEventPart
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseReasoningSummaryPartAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningSummaryPartAdded = "response.reasoning_summary_part.added"
    }
}
