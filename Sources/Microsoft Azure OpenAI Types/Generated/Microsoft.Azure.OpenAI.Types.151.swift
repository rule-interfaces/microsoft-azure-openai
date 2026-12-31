public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFailedEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseFailedEvent.TypeValue
        public var sequenceNumber: Int64
        public var response: Microsoft.Azure.OpenAI.Response

        @inline(never)
        public init(sequenceNumber: Int64, response: Microsoft.Azure.OpenAI.Response) {
            self.sequenceNumber = sequenceNumber
            self.response = response
            self.type = .responseFailed
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseFailedEvent.TypeValue, sequenceNumber: Int64, response: Microsoft.Azure.OpenAI.Response) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.response = response
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseFailedEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseFailedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFailed = "response.failed"
    }
}
