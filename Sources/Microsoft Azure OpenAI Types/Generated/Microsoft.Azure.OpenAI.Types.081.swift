public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatCompletionResponseChoices: Hashable, Sendable, JSON.Coded {
        public var finishReason: Microsoft.Azure.OpenAI.CreateChatCompletionResponseChoices.FinishReason
        public var index: Int64
        public var message: Microsoft.Azure.OpenAI.ChatCompletionResponseMessage
        public var logprobs: Microsoft.Azure.OpenAI.CreateChatCompletionResponseChoicesLogprobs?
        public var contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultForChoice?

        public init(
            finishReason: Microsoft.Azure.OpenAI.CreateChatCompletionResponseChoices.FinishReason,
            index: Int64,
            message: Microsoft.Azure.OpenAI.ChatCompletionResponseMessage,
            logprobs: Microsoft.Azure.OpenAI.CreateChatCompletionResponseChoicesLogprobs? = nil,
            contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultForChoice? = nil
        ) {
            self.finishReason = finishReason
            self.index = index
            self.message = message
            self.logprobs = logprobs
            self.contentFilterResults = contentFilterResults
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionResponseChoices.FinishReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stop": .stop
            case "length": .length
            case "tool_calls": .toolCalls
            case "content_filter": .contentFilter
            case "function_call": .functionCall
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stop: "stop"
        case .length: "length"
        case .toolCalls: "tool_calls"
        case .contentFilter: "content_filter"
        case .functionCall: "function_call"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionResponseChoices {
    public enum FinishReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stop
        case length
        case toolCalls
        case contentFilter
        case functionCall
        case other(String)
    }
}
