public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionResponseMessageAudio: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var expiresAt: Int64
        public var data: String
        public var transcript: String

        public init(id: String, expiresAt: Int64, data: String, transcript: String) {
            self.id = id
            self.expiresAt = expiresAt
            self.data = data
            self.transcript = transcript
        }
    }
}
