public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeAudioFormatsAudioPcma: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcma.TypeValue

        public init() {
            self.type = .audioPcma
        }

        private init(type: Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcma.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcma.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeAudioFormatsAudioPcma {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audioPcma = "audio/pcma"
    }
}
