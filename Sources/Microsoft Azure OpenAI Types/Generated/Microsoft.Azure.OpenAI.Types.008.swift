public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatCompletionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var choices: [Microsoft.Azure.OpenAI.CreateChatCompletionResponseChoices]
        public var created: Int64
        public var model: String
        public let object: Microsoft.Azure.OpenAI.CreateChatCompletionResponse.Object
        public var systemFingerprint: String?
        public var usage: Microsoft.Azure.OpenAI.CompletionUsage?
        public var promptFilterResults: [Microsoft.Azure.OpenAI.CreateChatCompletionResponse.PromptFilterResults]?

        public init(
            id: String,
            choices: [Microsoft.Azure.OpenAI.CreateChatCompletionResponseChoices],
            created: Int64,
            model: String,
            systemFingerprint: String? = nil,
            usage: Microsoft.Azure.OpenAI.CompletionUsage? = nil,
            promptFilterResults: [Microsoft.Azure.OpenAI.CreateChatCompletionResponse.PromptFilterResults]? = nil
        ) {
            self.id = id
            self.choices = choices
            self.created = created
            self.model = model
            self.systemFingerprint = systemFingerprint
            self.usage = usage
            self.promptFilterResults = promptFilterResults
            self.object = .chatCompletion
        }

        private init(
            id: String,
            choices: [Microsoft.Azure.OpenAI.CreateChatCompletionResponseChoices],
            created: Int64,
            model: String,
            object: Microsoft.Azure.OpenAI.CreateChatCompletionResponse.Object,
            systemFingerprint: String?,
            usage: Microsoft.Azure.OpenAI.CompletionUsage?,
            promptFilterResults: [Microsoft.Azure.OpenAI.CreateChatCompletionResponse.PromptFilterResults]?
        ) {
            self.id = id
            self.choices = choices
            self.created = created
            self.model = model
            self.object = object
            self.systemFingerprint = systemFingerprint
            self.usage = usage
            self.promptFilterResults = promptFilterResults
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionResponse.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatCompletion = "chat.completion"
    }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptFilterResults: Hashable, Sendable, JSON.Coded {
        public var promptIndex: Int32
        public var contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultForPrompt

        public init(promptIndex: Int32, contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultForPrompt) {
            self.promptIndex = promptIndex
            self.contentFilterResults = contentFilterResults
        }
    }
}
