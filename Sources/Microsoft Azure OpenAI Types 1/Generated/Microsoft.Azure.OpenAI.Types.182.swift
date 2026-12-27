public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseCodeInterpreterCallCodeDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDeltaEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var delta: String
        public var sequenceNumber: Int64

        public init(outputIndex: Int64, itemId: String, delta: String, sequenceNumber: Int64) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.type = .responseCodeInterpreterCallCodeDelta
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDeltaEvent.TypeValue, outputIndex: Int64, itemId: String, delta: String, sequenceNumber: Int64) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.delta = delta
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCodeInterpreterCallCodeDelta = "response.code_interpreter_call_code.delta"
    }
}
