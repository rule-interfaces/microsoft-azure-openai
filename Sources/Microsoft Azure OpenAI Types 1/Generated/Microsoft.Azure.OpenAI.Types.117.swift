public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunOutputItemSample: Hashable, Sendable, JSON.Coded {
        public var input: [Microsoft.Azure.OpenAI.EvalRunOutputItemSampleInput]
        public var output: [Microsoft.Azure.OpenAI.EvalRunOutputItemSampleOutput]
        public var finishReason: String
        public var model: String
        public var usage: Microsoft.Azure.OpenAI.EvalRunOutputItemSampleUsage
        public var error: Microsoft.Azure.OpenAI.EvalApiError
        public var temperature: Double
        public var maxCompletionTokens: Int64
        public var topP: Double
        public var seed: Int64

        public init(
            input: [Microsoft.Azure.OpenAI.EvalRunOutputItemSampleInput],
            output: [Microsoft.Azure.OpenAI.EvalRunOutputItemSampleOutput],
            finishReason: String,
            model: String,
            usage: Microsoft.Azure.OpenAI.EvalRunOutputItemSampleUsage,
            error: Microsoft.Azure.OpenAI.EvalApiError,
            temperature: Double,
            maxCompletionTokens: Int64,
            topP: Double,
            seed: Int64
        ) {
            self.input = input
            self.output = output
            self.finishReason = finishReason
            self.model = model
            self.usage = usage
            self.error = error
            self.temperature = temperature
            self.maxCompletionTokens = maxCompletionTokens
            self.topP = topP
            self.seed = seed
        }
    }
}
