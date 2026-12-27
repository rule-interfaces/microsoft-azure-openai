public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateRequestGAAudioOutput: Hashable, Sendable, JSON.Coded {
        public var format: Microsoft.Azure.OpenAI.RealtimeAudioFormats?
        public var voice: Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice?
        public var speed: Double?

        public init(format: Microsoft.Azure.OpenAI.RealtimeAudioFormats? = nil, voice: Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice? = nil, speed: Double? = nil) {
            self.format = format
            self.voice = voice
            self.speed = speed
        }
    }
}
