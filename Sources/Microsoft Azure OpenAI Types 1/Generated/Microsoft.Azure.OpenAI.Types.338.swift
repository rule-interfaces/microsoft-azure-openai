public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionResponseMessageAnnotations: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAnnotations.TypeValue
        public var urlCitation: Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAnnotationsUrlCitation

        public init(urlCitation: Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAnnotationsUrlCitation) {
            self.urlCitation = urlCitation
            self.type = .urlCitation
        }

        private init(type: Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAnnotations.TypeValue, urlCitation: Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAnnotationsUrlCitation) {
            self.type = type
            self.urlCitation = urlCitation
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAnnotations.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAnnotations {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urlCitation = "url_citation"
    }
}
