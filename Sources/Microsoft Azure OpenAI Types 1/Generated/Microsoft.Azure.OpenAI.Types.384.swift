public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeAudioFormatsAudioPcm: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcm.TypeValue
        public var rate: Double?

        public init(rate: Double? = nil) {
            self.rate = rate
            self.type = .audioPcm
        }

        private init(type: Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcm.TypeValue, rate: Double?) {
            self.type = type
            self.rate = rate
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcm.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcm {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audioPcm = "audio/pcm"
    }
}
