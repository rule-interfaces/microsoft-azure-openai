public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatCompletionStreamResponseChoices: Hashable, Sendable, JSON.Coded {
        public var delta: Microsoft.Azure.OpenAI.ChatCompletionStreamResponseDelta
        public var index: Int64
        public var logprobs: Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponseChoicesLogprobs?
        public var finishReason: Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponseChoices.FinishReason?

        public init(
            delta: Microsoft.Azure.OpenAI.ChatCompletionStreamResponseDelta,
            index: Int64,
            logprobs: Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponseChoicesLogprobs? = nil,
            finishReason: Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponseChoices.FinishReason? = nil
        ) {
            self.delta = delta
            self.index = index
            self.logprobs = logprobs
            self.finishReason = finishReason
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponseChoices.FinishReason {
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

extension Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponseChoices {
    public enum FinishReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stop
        case length
        case toolCalls
        case contentFilter
        case functionCall
        case other(String)
    }
}
