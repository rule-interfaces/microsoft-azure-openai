public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionMessageToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Microsoft.Azure.OpenAI.ChatCompletionMessageToolCall.TypeValue
        public var function: Microsoft.Azure.OpenAI.ChatCompletionMessageToolCallFunction

        public init(id: String, function: Microsoft.Azure.OpenAI.ChatCompletionMessageToolCallFunction) {
            self.id = id
            self.function = function
            self.type = .function
        }

        private init(id: String, type: Microsoft.Azure.OpenAI.ChatCompletionMessageToolCall.TypeValue, function: Microsoft.Azure.OpenAI.ChatCompletionMessageToolCallFunction) {
            self.id = id
            self.type = type
            self.function = function
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionMessageToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionMessageToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
