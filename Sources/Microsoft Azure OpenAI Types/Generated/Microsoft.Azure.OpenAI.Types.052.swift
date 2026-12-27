public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterForResponsesAPI: Hashable, Sendable, JSON.Coded {
        public var blocked: Bool
        public var sourceType: String
        public var contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultsForResponsesAPI
        public var contentFilterOffsets: Microsoft.Azure.OpenAI.ContentFilterResultOffsets
        public var toolCallId: String?

        public init(
            blocked: Bool,
            sourceType: String,
            contentFilterResults: Microsoft.Azure.OpenAI.ContentFilterResultsForResponsesAPI,
            contentFilterOffsets: Microsoft.Azure.OpenAI.ContentFilterResultOffsets,
            toolCallId: String? = nil
        ) {
            self.blocked = blocked
            self.sourceType = sourceType
            self.contentFilterResults = contentFilterResults
            self.contentFilterOffsets = contentFilterOffsets
            self.toolCallId = toolCallId
        }
    }
}
