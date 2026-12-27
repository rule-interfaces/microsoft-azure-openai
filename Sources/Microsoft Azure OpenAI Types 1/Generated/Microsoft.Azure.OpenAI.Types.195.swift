public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseImageGenCallCompletedEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseImageGenCallCompletedEvent.TypeValue
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var itemId: String

        public init(outputIndex: Int64, sequenceNumber: Int64, itemId: String) {
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
            self.type = .responseImageGenerationCallCompleted
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseImageGenCallCompletedEvent.TypeValue, outputIndex: Int64, sequenceNumber: Int64, itemId: String) {
            self.type = type
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseImageGenCallCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseImageGenCallCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseImageGenerationCallCompleted = "response.image_generation_call.completed"
    }
}
