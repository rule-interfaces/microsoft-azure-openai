public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseIncompleteEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseIncompleteEvent.TypeValue
        public var response: Microsoft.Azure.OpenAI.Response
        public var sequenceNumber: Int64

        @inline(never)
        public init(response: Microsoft.Azure.OpenAI.Response, sequenceNumber: Int64) {
            self.response = response
            self.sequenceNumber = sequenceNumber
            self.type = .responseIncomplete
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseIncompleteEvent.TypeValue, response: Microsoft.Azure.OpenAI.Response, sequenceNumber: Int64) {
            self.type = type
            self.response = response
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseIncompleteEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseIncompleteEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseIncomplete = "response.incomplete"
    }
}
