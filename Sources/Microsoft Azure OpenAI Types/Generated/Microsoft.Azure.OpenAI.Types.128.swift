public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchPreviewTool: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.WebSearchPreviewTool.TypeValue
        public var userLocation: Microsoft.Azure.OpenAI.ApproximateLocation?
        public var searchContextSize: Microsoft.Azure.OpenAI.WebSearchPreviewTool.SearchContextSize?
        public var searchContentTypes: [Microsoft.Azure.OpenAI.WebSearchPreviewTool.SearchContentTypes]?

        public init(
            userLocation: Microsoft.Azure.OpenAI.ApproximateLocation? = nil,
            searchContextSize: Microsoft.Azure.OpenAI.WebSearchPreviewTool.SearchContextSize? = nil,
            searchContentTypes: [Microsoft.Azure.OpenAI.WebSearchPreviewTool.SearchContentTypes]? = nil
        ) {
            self.userLocation = userLocation
            self.searchContextSize = searchContextSize
            self.searchContentTypes = searchContentTypes
            self.type = .webSearchPreview
        }

        private init(
            type: Microsoft.Azure.OpenAI.WebSearchPreviewTool.TypeValue,
            userLocation: Microsoft.Azure.OpenAI.ApproximateLocation?,
            searchContextSize: Microsoft.Azure.OpenAI.WebSearchPreviewTool.SearchContextSize?,
            searchContentTypes: [Microsoft.Azure.OpenAI.WebSearchPreviewTool.SearchContentTypes]?
        ) {
            self.type = type
            self.userLocation = userLocation
            self.searchContextSize = searchContextSize
            self.searchContentTypes = searchContentTypes
        }
    }
}

extension Microsoft.Azure.OpenAI.WebSearchPreviewTool.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.WebSearchPreviewTool.SearchContextSize {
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

extension Microsoft.Azure.OpenAI.WebSearchPreviewTool.SearchContentTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.WebSearchPreviewTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchPreview = "web_search_preview"
    }
}

extension Microsoft.Azure.OpenAI.WebSearchPreviewTool {
    public enum SearchContextSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.WebSearchPreviewTool {
    public enum SearchContentTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case other(String)
    }
}
