public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionUsagePromptTokensDetails: Hashable, Sendable, JSON.Coded {
        public var audioTokens: Int64?
        public var cachedTokens: Int64?

        public init(audioTokens: Int64? = nil, cachedTokens: Int64? = nil) {
            self.audioTokens = audioTokens
            self.cachedTokens = cachedTokens
        }
    }
}
