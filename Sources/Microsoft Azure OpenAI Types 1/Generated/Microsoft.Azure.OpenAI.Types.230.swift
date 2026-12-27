public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolsFileSearchTypeOnly: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.AssistantToolsFileSearchTypeOnly.TypeValue

        public init() {
            self.type = .fileSearch
        }

        private init(type: Microsoft.Azure.OpenAI.AssistantToolsFileSearchTypeOnly.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.AssistantToolsFileSearchTypeOnly.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.AssistantToolsFileSearchTypeOnly {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}
