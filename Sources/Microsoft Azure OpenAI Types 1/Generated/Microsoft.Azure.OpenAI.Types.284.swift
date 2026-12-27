public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunOutputItemSampleUsage: Hashable, Sendable, JSON.Coded {
        public var totalTokens: Int64
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var cachedTokens: Int64

        public init(totalTokens: Int64, completionTokens: Int64, promptTokens: Int64, cachedTokens: Int64) {
            self.totalTokens = totalTokens
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.cachedTokens = cachedTokens
        }
    }
}
