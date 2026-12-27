public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceCustom: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ToolChoiceCustom.TypeValue
        public var name: String

        public init(name: String) {
            self.name = name
            self.type = .custom
        }

        private init(type: Microsoft.Azure.OpenAI.ToolChoiceCustom.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolChoiceCustom.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ToolChoiceCustom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
