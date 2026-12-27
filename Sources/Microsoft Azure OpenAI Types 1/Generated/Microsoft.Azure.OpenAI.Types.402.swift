public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseLogProbTopLogprobs: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var logprob: Double?

        public init(token: String? = nil, logprob: Double? = nil) {
            self.token = token
            self.logprob = logprob
        }
    }
}
