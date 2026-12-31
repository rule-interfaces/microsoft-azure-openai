public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatCompletionStreamResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var choices: [Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponseChoices]
        public var created: Int64
        public var model: String
        public let object: Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponse.Object
        public var systemFingerprint: String?
        public var usage: Microsoft.Azure.OpenAI.CompletionUsage?
        public var delta: Microsoft.Azure.OpenAI.ChatCompletionStreamResponseDelta?
        public var contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultForChoice?

        @inline(never)
        public init(
            id: String,
            choices: [Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponseChoices],
            created: Int64,
            model: String,
            systemFingerprint: String? = nil,
            usage: Microsoft.Azure.OpenAI.CompletionUsage? = nil,
            delta: Microsoft.Azure.OpenAI.ChatCompletionStreamResponseDelta? = nil,
            contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultForChoice? = nil
        ) {
            self.id = id
            self.choices = choices
            self.created = created
            self.model = model
            self.systemFingerprint = systemFingerprint
            self.usage = usage
            self.delta = delta
            self.contentFilterResults = contentFilterResults
            self.object = .chatCompletionChunk
        }

        private init(
            id: String,
            choices: [Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponseChoices],
            created: Int64,
            model: String,
            object: Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponse.Object,
            systemFingerprint: String?,
            usage: Microsoft.Azure.OpenAI.CompletionUsage?,
            delta: Microsoft.Azure.OpenAI.ChatCompletionStreamResponseDelta?,
            contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultForChoice?
        ) {
            self.id = id
            self.choices = choices
            self.created = created
            self.model = model
            self.object = object
            self.systemFingerprint = systemFingerprint
            self.usage = usage
            self.delta = delta
            self.contentFilterResults = contentFilterResults
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponse.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionStreamResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatCompletionChunk = "chat.completion.chunk"
    }
}
