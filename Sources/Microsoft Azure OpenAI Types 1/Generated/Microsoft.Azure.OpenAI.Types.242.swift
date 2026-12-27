public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestAssistantMessageFunctionCall: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var name: String

        public init(arguments: String, name: String) {
            self.arguments = arguments
            self.name = name
        }
    }
}
