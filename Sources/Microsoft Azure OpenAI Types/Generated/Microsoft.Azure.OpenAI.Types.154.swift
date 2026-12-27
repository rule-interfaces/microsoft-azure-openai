public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseOutputItemAddedEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseOutputItemAddedEvent.TypeValue
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var item: Microsoft.Azure.OpenAI.OutputItem

        public init(outputIndex: Int64, sequenceNumber: Int64, item: Microsoft.Azure.OpenAI.OutputItem) {
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.item = item
            self.type = .responseOutputItemAdded
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseOutputItemAddedEvent.TypeValue, outputIndex: Int64, sequenceNumber: Int64, item: Microsoft.Azure.OpenAI.OutputItem) {
            self.type = type
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.item = item
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseOutputItemAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseOutputItemAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputItemAdded = "response.output_item.added"
    }
}
