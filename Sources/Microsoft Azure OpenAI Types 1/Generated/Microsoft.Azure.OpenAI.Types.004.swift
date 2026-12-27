public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionStreamOptions: Hashable, Sendable, JSON.Coded {
        public var includeUsage: Bool?
        public var includeObfuscation: Bool?

        public init(includeUsage: Bool? = nil, includeObfuscation: Bool? = nil) {
            self.includeUsage = includeUsage
            self.includeObfuscation = includeObfuscation
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionTool: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ChatCompletionTool.TypeValue
        public var function: Microsoft.Azure.OpenAI.FunctionObject

        public init(function: Microsoft.Azure.OpenAI.FunctionObject) {
            self.function = function
            self.type = .function
        }

        private init(type: Microsoft.Azure.OpenAI.ChatCompletionTool.TypeValue, function: Microsoft.Azure.OpenAI.FunctionObject) {
            self.type = type
            self.function = function
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionTool.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
