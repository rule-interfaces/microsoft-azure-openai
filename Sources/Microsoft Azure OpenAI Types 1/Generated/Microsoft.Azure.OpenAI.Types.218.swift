public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepCompletionUsage: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var totalTokens: Int64

        public init(completionTokens: Int64, promptTokens: Int64, totalTokens: Int64) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
        }
    }
}
