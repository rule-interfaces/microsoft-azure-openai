public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUsage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var inputTokensDetails: Microsoft.Azure.OpenAI.BatchUsageInputTokensDetails
        public var outputTokens: Int64
        public var outputTokensDetails: Microsoft.Azure.OpenAI.BatchUsageOutputTokensDetails
        public var totalTokens: Int64

        public init(
            inputTokens: Int64,
            inputTokensDetails: Microsoft.Azure.OpenAI.BatchUsageInputTokensDetails,
            outputTokens: Int64,
            outputTokensDetails: Microsoft.Azure.OpenAI.BatchUsageOutputTokensDetails,
            totalTokens: Int64
        ) {
            self.inputTokens = inputTokens
            self.inputTokensDetails = inputTokensDetails
            self.outputTokens = outputTokens
            self.outputTokensDetails = outputTokensDetails
            self.totalTokens = totalTokens
        }
    }
}
