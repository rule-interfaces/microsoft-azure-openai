public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolsFileSearchFileSearch: Hashable, Sendable, JSON.Coded {
        public var maxNumResults: Int64?
        public var rankingOptions: Microsoft.Azure.OpenAI.FileSearchRankingOptions?

        public init(maxNumResults: Int64? = nil, rankingOptions: Microsoft.Azure.OpenAI.FileSearchRankingOptions? = nil) {
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
        }
    }
}
