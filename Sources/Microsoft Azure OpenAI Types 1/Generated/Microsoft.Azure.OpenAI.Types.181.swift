public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseAudioTranscriptDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseAudioTranscriptDoneEvent.TypeValue
        public var sequenceNumber: Int64
        public var responseId: String?

        public init(sequenceNumber: Int64, responseId: String? = nil) {
            self.sequenceNumber = sequenceNumber
            self.responseId = responseId
            self.type = .responseAudioTranscriptDone
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseAudioTranscriptDoneEvent.TypeValue, sequenceNumber: Int64, responseId: String?) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.responseId = responseId
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseAudioTranscriptDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseAudioTranscriptDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseAudioTranscriptDone = "response.audio.transcript.done"
    }
}
