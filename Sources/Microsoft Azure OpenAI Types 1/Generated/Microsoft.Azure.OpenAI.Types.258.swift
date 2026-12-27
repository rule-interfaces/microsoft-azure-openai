public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterCompletionTextSpanDetectionResult: Hashable, Sendable, JSON.Coded {
        public var filtered: Bool
        public var detected: Bool
        public var details: [Microsoft.Azure.OpenAI.ContentFilterCompletionTextSpan]

        public init(filtered: Bool, detected: Bool, details: [Microsoft.Azure.OpenAI.ContentFilterCompletionTextSpan]) {
            self.filtered = filtered
            self.detected = detected
            self.details = details
        }
    }
}
