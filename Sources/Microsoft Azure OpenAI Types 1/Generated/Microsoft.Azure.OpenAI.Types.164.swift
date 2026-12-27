public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceComputer: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ToolChoiceComputer.TypeValue

        public init() {
            self.type = .computer
        }

        private init(type: Microsoft.Azure.OpenAI.ToolChoiceComputer.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolChoiceComputer.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ToolChoiceComputer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computer
    }
}
