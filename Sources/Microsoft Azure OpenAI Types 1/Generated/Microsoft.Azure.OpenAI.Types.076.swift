public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionNamedToolChoice: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoice.TypeValue
        public var function: Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceFunction

        public init(function: Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceFunction) {
            self.function = function
            self.type = .function
        }

        private init(type: Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoice.TypeValue, function: Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceFunction) {
            self.type = type
            self.function = function
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoice.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoice {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
