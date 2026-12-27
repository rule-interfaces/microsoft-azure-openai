public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateRequestClientSecret: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var expiresAt: Int64

        public init(value: String, expiresAt: Int64) {
            self.value = value
            self.expiresAt = expiresAt
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateRequestInputAudioTranscription: Hashable, Sendable, JSON.Coded {
        public var model: String?

        public init(model: String? = nil) {
            self.model = model
        }
    }
}
