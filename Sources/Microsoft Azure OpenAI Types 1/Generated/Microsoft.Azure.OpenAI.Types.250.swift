public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionUsageCompletionTokensDetails: Hashable, Sendable, JSON.Coded {
        public var acceptedPredictionTokens: Int64?
        public var audioTokens: Int64?
        public var reasoningTokens: Int64?
        public var rejectedPredictionTokens: Int64?

        public init(acceptedPredictionTokens: Int64? = nil, audioTokens: Int64? = nil, reasoningTokens: Int64? = nil, rejectedPredictionTokens: Int64? = nil) {
            self.acceptedPredictionTokens = acceptedPredictionTokens
            self.audioTokens = audioTokens
            self.reasoningTokens = reasoningTokens
            self.rejectedPredictionTokens = rejectedPredictionTokens
        }
    }
}
