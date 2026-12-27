public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFileSearchCallInProgressEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseFileSearchCallInProgressEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var sequenceNumber: Int64

        public init(outputIndex: Int64, itemId: String, sequenceNumber: Int64) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.type = .responseFileSearchCallInProgress
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseFileSearchCallInProgressEvent.TypeValue, outputIndex: Int64, itemId: String, sequenceNumber: Int64) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseFileSearchCallInProgressEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseFileSearchCallInProgressEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFileSearchCallInProgress = "response.file_search_call.in_progress"
    }
}
