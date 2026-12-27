public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseContentPartDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseContentPartDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var sequenceNumber: Int64
        public var part: Microsoft.Azure.OpenAI.OutputContent

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, sequenceNumber: Int64, part: Microsoft.Azure.OpenAI.OutputContent) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
            self.type = .responseContentPartDone
        }

        private init(
            type: Microsoft.Azure.OpenAI.ResponseContentPartDoneEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            sequenceNumber: Int64,
            part: Microsoft.Azure.OpenAI.OutputContent
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseContentPartDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseContentPartDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseContentPartDone = "response.content_part.done"
    }
}
