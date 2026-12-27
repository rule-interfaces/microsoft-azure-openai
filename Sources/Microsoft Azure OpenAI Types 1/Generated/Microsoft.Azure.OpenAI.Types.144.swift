public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeTranscriptionSessionCreateResponseClientSecret: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var expiresAt: Int64

        public init(value: String, expiresAt: Int64) {
            self.value = value
            self.expiresAt = expiresAt
        }
    }
}
