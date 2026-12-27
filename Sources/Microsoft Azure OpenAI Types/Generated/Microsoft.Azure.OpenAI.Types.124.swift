public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearchTool: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.FileSearchTool.TypeValue
        public var vectorStoreIds: [String]
        public var maxNumResults: Int64?
        public var rankingOptions: Microsoft.Azure.OpenAI.RankingOptions?
        public var filters: Microsoft.Azure.OpenAI.Filters?

        public init(vectorStoreIds: [String], maxNumResults: Int64? = nil, rankingOptions: Microsoft.Azure.OpenAI.RankingOptions? = nil, filters: Microsoft.Azure.OpenAI.Filters? = nil) {
            self.vectorStoreIds = vectorStoreIds
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
            self.filters = filters
            self.type = .fileSearch
        }

        private init(
            type: Microsoft.Azure.OpenAI.FileSearchTool.TypeValue,
            vectorStoreIds: [String],
            maxNumResults: Int64?,
            rankingOptions: Microsoft.Azure.OpenAI.RankingOptions?,
            filters: Microsoft.Azure.OpenAI.Filters?
        ) {
            self.type = type
            self.vectorStoreIds = vectorStoreIds
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
            self.filters = filters
        }
    }
}

extension Microsoft.Azure.OpenAI.FileSearchTool.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FileSearchTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}
