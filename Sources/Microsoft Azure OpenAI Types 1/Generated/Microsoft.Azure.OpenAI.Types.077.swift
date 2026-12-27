public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionNamedToolChoiceCustom: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceCustom.TypeValue
        public var custom: Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceCustomCustom

        public init(custom: Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceCustomCustom) {
            self.custom = custom
            self.type = .custom
        }

        private init(type: Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceCustom.TypeValue, custom: Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceCustomCustom) {
            self.type = type
            self.custom = custom
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceCustom.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceCustom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
