public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFunctionCallArgumentsDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseFunctionCallArgumentsDeltaEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var delta: String

        public init(itemId: String, outputIndex: Int64, sequenceNumber: Int64, delta: String) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.delta = delta
            self.type = .responseFunctionCallArgumentsDelta
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseFunctionCallArgumentsDeltaEvent.TypeValue, itemId: String, outputIndex: Int64, sequenceNumber: Int64, delta: String) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.delta = delta
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseFunctionCallArgumentsDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseFunctionCallArgumentsDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFunctionCallArgumentsDelta = "response.function_call_arguments.delta"
    }
}
