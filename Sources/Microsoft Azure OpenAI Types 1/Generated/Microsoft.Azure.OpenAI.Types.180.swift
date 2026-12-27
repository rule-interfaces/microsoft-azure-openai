public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseAudioTranscriptDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseAudioTranscriptDeltaEvent.TypeValue
        public var delta: String
        public var sequenceNumber: Int64
        public var responseId: String?

        public init(delta: String, sequenceNumber: Int64, responseId: String? = nil) {
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.responseId = responseId
            self.type = .responseAudioTranscriptDelta
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseAudioTranscriptDeltaEvent.TypeValue, delta: String, sequenceNumber: Int64, responseId: String?) {
            self.type = type
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.responseId = responseId
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseAudioTranscriptDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseAudioTranscriptDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseAudioTranscriptDelta = "response.audio.transcript.delta"
    }
}
