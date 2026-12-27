public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchTool: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.WebSearchTool.TypeValue
        public var filters: Microsoft.Azure.OpenAI.WebSearchToolFilters?
        public var userLocation: Microsoft.Azure.OpenAI.WebSearchApproximateLocation?
        public var searchContextSize: Microsoft.Azure.OpenAI.WebSearchTool.SearchContextSize?

        public init(
            filters: Microsoft.Azure.OpenAI.WebSearchToolFilters? = nil,
            userLocation: Microsoft.Azure.OpenAI.WebSearchApproximateLocation? = nil,
            searchContextSize: Microsoft.Azure.OpenAI.WebSearchTool.SearchContextSize? = nil
        ) {
            self.filters = filters
            self.userLocation = userLocation
            self.searchContextSize = searchContextSize
            self.type = .webSearch
        }

        private init(
            type: Microsoft.Azure.OpenAI.WebSearchTool.TypeValue,
            filters: Microsoft.Azure.OpenAI.WebSearchToolFilters?,
            userLocation: Microsoft.Azure.OpenAI.WebSearchApproximateLocation?,
            searchContextSize: Microsoft.Azure.OpenAI.WebSearchTool.SearchContextSize?
        ) {
            self.type = type
            self.filters = filters
            self.userLocation = userLocation
            self.searchContextSize = searchContextSize
        }
    }
}

extension Microsoft.Azure.OpenAI.WebSearchTool.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.WebSearchTool.SearchContextSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.WebSearchTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearch = "web_search"
    }
}

extension Microsoft.Azure.OpenAI.WebSearchTool {
    public enum SearchContextSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
