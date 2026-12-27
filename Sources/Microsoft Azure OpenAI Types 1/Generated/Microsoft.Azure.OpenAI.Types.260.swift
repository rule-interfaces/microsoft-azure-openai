public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCompletionResponseChoicesLogprobs: Hashable, Sendable, JSON.Coded {
        public var textOffset: [Int32]?
        public var tokenLogprobs: [Double]?
        public var tokens: [String]?
        public var topLogprobs: [JSON]?

        public init(textOffset: [Int32]? = nil, tokenLogprobs: [Double]? = nil, tokens: [String]? = nil, topLogprobs: [JSON]? = nil) {
            self.textOffset = textOffset
            self.tokenLogprobs = tokenLogprobs
            self.tokens = tokens
            self.topLogprobs = topLogprobs
        }
    }
}
