public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeAudioFormatsAudioPcmu: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcmu.TypeValue

        public init() {
            self.type = .audioPcmu
        }

        private init(type: Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcmu.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcmu.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcmu {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audioPcmu = "audio/pcmu"
    }
}
