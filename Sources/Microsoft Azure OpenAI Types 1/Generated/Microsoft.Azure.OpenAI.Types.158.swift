public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceFileSearch: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ToolChoiceFileSearch.TypeValue

        public init() {
            self.type = .fileSearch
        }

        private init(type: Microsoft.Azure.OpenAI.ToolChoiceFileSearch.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolChoiceFileSearch.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ToolChoiceFileSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}
