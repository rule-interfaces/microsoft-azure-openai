public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatCompletionStreamResponseChoicesLogprobs: Hashable, Sendable, JSON.Coded {
        public var content: [Microsoft.Azure.OpenAI.ChatCompletionTokenLogprob]?
        public var refusal: [Microsoft.Azure.OpenAI.ChatCompletionTokenLogprob]?

        public init(content: [Microsoft.Azure.OpenAI.ChatCompletionTokenLogprob]? = nil, refusal: [Microsoft.Azure.OpenAI.ChatCompletionTokenLogprob]? = nil) {
            self.content = content
            self.refusal = refusal
        }
    }
}
