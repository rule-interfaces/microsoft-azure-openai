public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsFileSearchResultObjectContent: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var text: String?

        public init(type: String? = nil, text: String? = nil) {
            self.type = type
            self.text = text
        }
    }
}
