public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchToolFilters: Hashable, Sendable, JSON.Coded {
        public var allowedDomains: [String]?

        public init(allowedDomains: [String]? = nil) {
            self.allowedDomains = allowedDomains
        }
    }
}
