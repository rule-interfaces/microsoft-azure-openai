public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputContentReasoningTextContent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.OutputContentReasoningTextContent.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .reasoningText
        }

        private init(type: Microsoft.Azure.OpenAI.OutputContentReasoningTextContent.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension Microsoft.Azure.OpenAI.OutputContentReasoningTextContent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.OutputContentReasoningTextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoningText = "reasoning_text"
    }
}
