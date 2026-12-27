public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunPerModelUsage: Hashable, Sendable, JSON.Coded {
        public var modelName: String
        public var invocationCount: Int64
        public var promptTokens: Int64
        public var completionTokens: Int64
        public var totalTokens: Int64
        public var cachedTokens: Int64

        public init(modelName: String, invocationCount: Int64, promptTokens: Int64, completionTokens: Int64, totalTokens: Int64, cachedTokens: Int64) {
            self.modelName = modelName
            self.invocationCount = invocationCount
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.totalTokens = totalTokens
            self.cachedTokens = cachedTokens
        }
    }
}
