public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeFunctionTool: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var description: String?
        public var parameters: JSON?

        public init(type: String? = nil, name: String? = nil, description: String? = nil, parameters: JSON? = nil) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceFunction: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ToolChoiceFunction.TypeValue
        public var name: String

        public init(name: String) {
            self.name = name
            self.type = .function
        }

        private init(type: Microsoft.Azure.OpenAI.ToolChoiceFunction.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension Microsoft.Azure.OpenAI.ToolChoiceFunction.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ToolChoiceFunction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
