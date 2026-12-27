public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceWebSearchPreview20250311: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview20250311.TypeValue

        public init() {
            self.type = .webSearchPreview20250311
        }

        private init(type: Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview20250311.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview20250311.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ToolChoiceWebSearchPreview20250311 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchPreview20250311 = "web_search_preview_2025_03_11"
    }
}
