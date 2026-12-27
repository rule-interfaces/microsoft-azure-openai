public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionMessageToolCallChunk: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var id: String?
        public var type: String?
        public var function: Microsoft.Azure.OpenAI.ChatCompletionMessageToolCallChunkFunction?

        public init(index: Int64, id: String? = nil, type: String? = nil, function: Microsoft.Azure.OpenAI.ChatCompletionMessageToolCallChunkFunction? = nil) {
            self.index = index
            self.id = id
            self.type = type
            self.function = function
        }
    }
}
