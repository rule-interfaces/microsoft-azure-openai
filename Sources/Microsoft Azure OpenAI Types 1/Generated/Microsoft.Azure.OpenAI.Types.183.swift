public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseCodeInterpreterCallCodeDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDoneEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var code: String
        public var sequenceNumber: Int64

        public init(outputIndex: Int64, itemId: String, code: String, sequenceNumber: Int64) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.code = code
            self.sequenceNumber = sequenceNumber
            self.type = .responseCodeInterpreterCallCodeDone
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDoneEvent.TypeValue, outputIndex: Int64, itemId: String, code: String, sequenceNumber: Int64) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.code = code
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseCodeInterpreterCallCodeDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCodeInterpreterCallCodeDone = "response.code_interpreter_call_code.done"
    }
}
