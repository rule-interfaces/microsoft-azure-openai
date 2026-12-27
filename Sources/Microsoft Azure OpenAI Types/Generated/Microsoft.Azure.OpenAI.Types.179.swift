public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionSearch: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.WebSearchActionSearch.TypeValue
        public var query: String
        public var queries: [String]?
        public var sources: [Microsoft.Azure.OpenAI.WebSearchActionSearchSources]?

        public init(query: String, queries: [String]? = nil, sources: [Microsoft.Azure.OpenAI.WebSearchActionSearchSources]? = nil) {
            self.query = query
            self.queries = queries
            self.sources = sources
            self.type = .search
        }

        private init(type: Microsoft.Azure.OpenAI.WebSearchActionSearch.TypeValue, query: String, queries: [String]?, sources: [Microsoft.Azure.OpenAI.WebSearchActionSearchSources]?) {
            self.type = type
            self.query = query
            self.queries = queries
            self.sources = sources
        }
    }
}

extension Microsoft.Azure.OpenAI.WebSearchActionSearch.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.WebSearchActionSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case search
    }
}
