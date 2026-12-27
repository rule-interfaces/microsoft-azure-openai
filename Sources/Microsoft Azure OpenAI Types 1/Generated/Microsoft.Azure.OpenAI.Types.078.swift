public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionUsage: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var completionTokensDetails: Microsoft.Azure.OpenAI.CompletionUsageCompletionTokensDetails?
        public var promptTokensDetails: Microsoft.Azure.OpenAI.CompletionUsagePromptTokensDetails?

        public init(
            completionTokens: Int64,
            promptTokens: Int64,
            totalTokens: Int64,
            completionTokensDetails: Microsoft.Azure.OpenAI.CompletionUsageCompletionTokensDetails? = nil,
            promptTokensDetails: Microsoft.Azure.OpenAI.CompletionUsagePromptTokensDetails? = nil
        ) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
            self.completionTokensDetails = completionTokensDetails
            self.promptTokensDetails = promptTokensDetails
        }
    }
}
