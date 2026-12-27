public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUsageInputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var cachedTokens: Int64

        public init(cachedTokens: Int64) {
            self.cachedTokens = cachedTokens
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUsageOutputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var reasoningTokens: Int64

        public init(reasoningTokens: Int64) {
            self.reasoningTokens = reasoningTokens
        }
    }
}
