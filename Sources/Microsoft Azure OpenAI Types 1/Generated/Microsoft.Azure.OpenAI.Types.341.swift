public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionTokenLogprob: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var topLogprobs: [Microsoft.Azure.OpenAI.ChatCompletionTokenLogprobTopLogprobs]
        public var bytes: [Int64]?

        public init(token: String, logprob: Double, topLogprobs: [Microsoft.Azure.OpenAI.ChatCompletionTokenLogprobTopLogprobs], bytes: [Int64]? = nil) {
            self.token = token
            self.logprob = logprob
            self.topLogprobs = topLogprobs
            self.bytes = bytes
        }
    }
}
