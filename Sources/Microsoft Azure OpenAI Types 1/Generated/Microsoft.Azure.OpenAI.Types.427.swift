public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalItemContentItemObjectInputTextContent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.EvalItemContentItemObjectInputTextContent.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .inputText
        }

        private init(type: Microsoft.Azure.OpenAI.EvalItemContentItemObjectInputTextContent.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalItemContentItemObjectInputTextContent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.EvalItemContentItemObjectInputTextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputText = "input_text"
    }
}
