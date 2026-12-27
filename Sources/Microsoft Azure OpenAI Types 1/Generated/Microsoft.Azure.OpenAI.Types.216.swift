public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseAudioDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseAudioDeltaEvent.TypeValue
        public var sequenceNumber: Int64
        public var delta: IETF.RFC.`4648`.Base64.Bytes
        public var responseId: String?

        public init(sequenceNumber: Int64, delta: IETF.RFC.`4648`.Base64.Bytes, responseId: String? = nil) {
            self.sequenceNumber = sequenceNumber
            self.delta = delta
            self.responseId = responseId
            self.type = .responseAudioDelta
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseAudioDeltaEvent.TypeValue, sequenceNumber: Int64, delta: IETF.RFC.`4648`.Base64.Bytes, responseId: String?) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.delta = delta
            self.responseId = responseId
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseAudioDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseAudioDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseAudioDelta = "response.audio.delta"
    }
}
