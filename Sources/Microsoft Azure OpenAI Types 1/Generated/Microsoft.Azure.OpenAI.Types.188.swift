public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseCustomToolCallInputDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseCustomToolCallInputDoneEvent.TypeValue
        public var sequenceNumber: Int64
        public var outputIndex: Int64
        public var itemId: String
        public var input: String

        public init(sequenceNumber: Int64, outputIndex: Int64, itemId: String, input: String) {
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.input = input
            self.type = .responseCustomToolCallInputDone
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseCustomToolCallInputDoneEvent.TypeValue, sequenceNumber: Int64, outputIndex: Int64, itemId: String, input: String) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.input = input
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseCustomToolCallInputDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseCustomToolCallInputDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCustomToolCallInputDone = "response.custom_tool_call_input.done"
    }
}
