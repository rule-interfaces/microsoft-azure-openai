public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionMessageCustomToolCallCustom: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var input: String

        public init(name: String, input: String) {
            self.name = name
            self.input = input
        }
    }
}
