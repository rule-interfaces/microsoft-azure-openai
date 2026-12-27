public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentFilterPersonallyIdentifiableInformationResult: Hashable, Sendable, JSON.Coded {
        public var filtered: Bool
        public var detected: Bool
        public var redactedText: String?
        public var subCategories: [Microsoft.Azure.OpenAI.PiiSubCategoryResult]?

        public init(filtered: Bool, detected: Bool, redactedText: String? = nil, subCategories: [Microsoft.Azure.OpenAI.PiiSubCategoryResult]? = nil) {
            self.filtered = filtered
            self.detected = detected
            self.redactedText = redactedText
            self.subCategories = subCategories
        }
    }
}
