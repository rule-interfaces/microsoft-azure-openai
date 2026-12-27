public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseLogProb: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var logprob: Double
        public var topLogprobs: [Microsoft.Azure.OpenAI.ResponseLogProbTopLogprobs]?

        public init(token: String, logprob: Double, topLogprobs: [Microsoft.Azure.OpenAI.ResponseLogProbTopLogprobs]? = nil) {
            self.token = token
            self.logprob = logprob
            self.topLogprobs = topLogprobs
        }
    }
}
