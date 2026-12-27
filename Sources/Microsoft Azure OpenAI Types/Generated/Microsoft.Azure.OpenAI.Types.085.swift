public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCompletionResponseChoices: Hashable, Sendable, JSON.Coded {
        public var finishReason: Microsoft.Azure.OpenAI.CreateCompletionResponseChoices.FinishReason
        public var index: Int32
        public var text: String
        public var logprobs: Microsoft.Azure.OpenAI.CreateCompletionResponseChoicesLogprobs?
        public var contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultForChoice?

        public init(
            finishReason: Microsoft.Azure.OpenAI.CreateCompletionResponseChoices.FinishReason,
            index: Int32,
            text: String,
            logprobs: Microsoft.Azure.OpenAI.CreateCompletionResponseChoicesLogprobs? = nil,
            contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultForChoice? = nil
        ) {
            self.finishReason = finishReason
            self.index = index
            self.text = text
            self.logprobs = logprobs
            self.contentFilterResults = contentFilterResults
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateCompletionResponseChoices.FinishReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stop": .stop
            case "length": .length
            case "content_filter": .contentFilter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stop: "stop"
        case .length: "length"
        case .contentFilter: "content_filter"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateCompletionResponseChoices {
    public enum FinishReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stop
        case length
        case contentFilter
        case other(String)
    }
}
