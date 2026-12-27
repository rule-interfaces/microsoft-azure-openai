public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceComputerUsePreview: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ToolChoiceComputerUsePreview.TypeValue

        public init() {
            self.type = .computerUsePreview
        }

        private init(type: Microsoft.Azure.OpenAI.ToolChoiceComputerUsePreview.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolChoiceComputerUsePreview.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ToolChoiceComputerUsePreview {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerUsePreview = "computer_use_preview"
    }
}
