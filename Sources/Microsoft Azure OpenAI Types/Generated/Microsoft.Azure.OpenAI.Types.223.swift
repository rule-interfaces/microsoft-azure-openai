public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsFileSearchObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchObject.TypeValue
        public var fileSearch: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchObject.FileSearch

        public init(id: String, fileSearch: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchObject.FileSearch) {
            self.id = id
            self.fileSearch = fileSearch
            self.type = .fileSearch
        }

        private init(
            id: String,
            type: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchObject.TypeValue,
            fileSearch: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchObject.FileSearch
        ) {
            self.id = id
            self.type = type
            self.fileSearch = fileSearch
        }
    }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var rankingOptions: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchRankingOptionsObject?
        public var results: [Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchResultObject]?

        public init(
            rankingOptions: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchRankingOptionsObject? = nil,
            results: [Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFileSearchResultObject]? = nil
        ) {
            self.rankingOptions = rankingOptions
            self.results = results
        }
    }
}
