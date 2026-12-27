public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionAllowedToolsChoice: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ChatCompletionAllowedToolsChoice.TypeValue
        public var allowedTools: Microsoft.Azure.OpenAI.ChatCompletionAllowedTools

        public init(allowedTools: Microsoft.Azure.OpenAI.ChatCompletionAllowedTools) {
            self.allowedTools = allowedTools
            self.type = .allowedTools
        }

        private init(type: Microsoft.Azure.OpenAI.ChatCompletionAllowedToolsChoice.TypeValue, allowedTools: Microsoft.Azure.OpenAI.ChatCompletionAllowedTools) {
            self.type = type
            self.allowedTools = allowedTools
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionAllowedToolsChoice.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionAllowedToolsChoice {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowedTools = "allowed_tools"
    }
}
