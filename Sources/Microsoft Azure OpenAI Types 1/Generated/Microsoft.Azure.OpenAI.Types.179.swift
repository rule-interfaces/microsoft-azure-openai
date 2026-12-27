public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseAudioDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseAudioDoneEvent.TypeValue
        public var sequenceNumber: Int64
        public var responseId: String?

        public init(sequenceNumber: Int64, responseId: String? = nil) {
            self.sequenceNumber = sequenceNumber
            self.responseId = responseId
            self.type = .responseAudioDone
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseAudioDoneEvent.TypeValue, sequenceNumber: Int64, responseId: String?) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.responseId = responseId
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseAudioDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseAudioDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseAudioDone = "response.audio.done"
    }
}
