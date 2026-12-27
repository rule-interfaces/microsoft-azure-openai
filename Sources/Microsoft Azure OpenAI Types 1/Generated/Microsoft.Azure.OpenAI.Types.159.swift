public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceWebSearchPreview: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview.TypeValue

        public init() {
            self.type = .webSearchPreview
        }

        private init(type: Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchPreview = "web_search_preview"
    }
}
