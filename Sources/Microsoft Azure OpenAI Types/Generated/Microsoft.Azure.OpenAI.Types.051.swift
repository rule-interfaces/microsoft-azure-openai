public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseUsage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var inputTokensDetails: Microsoft.Azure.OpenAI.ResponseUsageInputTokensDetails
        public var outputTokens: Int64
        public var outputTokensDetails: Microsoft.Azure.OpenAI.ResponseUsageOutputTokensDetails
        public var totalTokens: Int64

        public init(
            inputTokens: Int64,
            inputTokensDetails: Microsoft.Azure.OpenAI.ResponseUsageInputTokensDetails,
            outputTokens: Int64,
            outputTokensDetails: Microsoft.Azure.OpenAI.ResponseUsageOutputTokensDetails,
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
