public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterCustomTopicResult: Hashable, Sendable, JSON.Coded {
        public var filtered: Bool
        public var details: [Microsoft.Azure.OpenAI.ContentFilterCustomTopicResult.Details]?

        public init(filtered: Bool, details: [Microsoft.Azure.OpenAI.ContentFilterCustomTopicResult.Details]? = nil) {
            self.filtered = filtered
            self.details = details
        }
    }
}

extension Microsoft.Azure.OpenAI.ContentFilterCustomTopicResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var detected: Bool
        public var id: String

        public init(detected: Bool, id: String) {
            self.detected = detected
            self.id = id
        }
    }
}
