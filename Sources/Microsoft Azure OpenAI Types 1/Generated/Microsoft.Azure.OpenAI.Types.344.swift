public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PiiSubCategoryResult: Hashable, Sendable, JSON.Coded {
        public var subCategory: String
        public var filtered: Bool
        public var detected: Bool
        public var redacted: Bool

        public init(subCategory: String, filtered: Bool, detected: Bool, redacted: Bool) {
            self.subCategory = subCategory
            self.filtered = filtered
            self.detected = detected
            self.redacted = redacted
        }
    }
}
