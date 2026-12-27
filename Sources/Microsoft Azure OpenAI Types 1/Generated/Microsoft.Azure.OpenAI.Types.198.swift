public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseImageGenCallPartialImageEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseImageGenCallPartialImageEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var sequenceNumber: Int64
        public var partialImageIndex: Int64
        public var partialImageB64: String

        public init(outputIndex: Int64, itemId: String, sequenceNumber: Int64, partialImageIndex: Int64, partialImageB64: String) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.partialImageIndex = partialImageIndex
            self.partialImageB64 = partialImageB64
            self.type = .responseImageGenerationCallPartialImage
        }

        private init(
            type: Microsoft.Azure.OpenAI.ResponseImageGenCallPartialImageEvent.TypeValue,
            outputIndex: Int64,
            itemId: String,
            sequenceNumber: Int64,
            partialImageIndex: Int64,
            partialImageB64: String
        ) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.partialImageIndex = partialImageIndex
            self.partialImageB64 = partialImageB64
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseImageGenCallPartialImageEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseImageGenCallPartialImageEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseImageGenerationCallPartialImage = "response.image_generation_call.partial_image"
    }
}
