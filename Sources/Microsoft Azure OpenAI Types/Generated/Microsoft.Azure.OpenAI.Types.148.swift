public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseContentPartAddedEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseContentPartAddedEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var part: Microsoft.Azure.OpenAI.OutputContent
        public var sequenceNumber: Int64

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, part: Microsoft.Azure.OpenAI.OutputContent, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.part = part
            self.sequenceNumber = sequenceNumber
            self.type = .responseContentPartAdded
        }

        private init(
            type: Microsoft.Azure.OpenAI.ResponseContentPartAddedEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            part: Microsoft.Azure.OpenAI.OutputContent,
            sequenceNumber: Int64
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.part = part
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseContentPartAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseContentPartAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseContentPartAdded = "response.content_part.added"
    }
}
