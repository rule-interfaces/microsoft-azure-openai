public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolsFileSearch: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.AssistantToolsFileSearch.TypeValue
        public var fileSearch: Microsoft.Azure.OpenAI.AssistantToolsFileSearchFileSearch?

        public init(fileSearch: Microsoft.Azure.OpenAI.AssistantToolsFileSearchFileSearch? = nil) {
            self.fileSearch = fileSearch
            self.type = .fileSearch
        }

        private init(type: Microsoft.Azure.OpenAI.AssistantToolsFileSearch.TypeValue, fileSearch: Microsoft.Azure.OpenAI.AssistantToolsFileSearchFileSearch?) {
            self.type = type
            self.fileSearch = fileSearch
        }
    }
}

extension Microsoft.Azure.OpenAI.AssistantToolsFileSearch.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.AssistantToolsFileSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}
