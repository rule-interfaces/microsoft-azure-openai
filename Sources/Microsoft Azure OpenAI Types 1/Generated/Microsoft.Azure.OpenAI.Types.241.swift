public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionMessageCustomToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Microsoft.Azure.OpenAI.ChatCompletionMessageCustomToolCall.TypeValue
        public var custom: Microsoft.Azure.OpenAI.ChatCompletionMessageCustomToolCallCustom

        public init(id: String, custom: Microsoft.Azure.OpenAI.ChatCompletionMessageCustomToolCallCustom) {
            self.id = id
            self.custom = custom
            self.type = .custom
        }

        private init(id: String, type: Microsoft.Azure.OpenAI.ChatCompletionMessageCustomToolCall.TypeValue, custom: Microsoft.Azure.OpenAI.ChatCompletionMessageCustomToolCallCustom) {
            self.id = id
            self.type = type
            self.custom = custom
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionMessageCustomToolCall.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionMessageCustomToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
