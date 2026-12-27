public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEmbeddingResponseUsage: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64
        public var totalTokens: Int64

        public init(promptTokens: Int64, totalTokens: Int64) {
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunOutputItemResult: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var score: Double
        public var passed: Bool
        public var type: String?
        public var sample: JSON?

        public init(name: String, score: Double, passed: Bool, type: String? = nil, sample: JSON? = nil) {
            self.name = name
            self.score = score
            self.passed = passed
            self.type = type
            self.sample = sample
        }
    }
}
