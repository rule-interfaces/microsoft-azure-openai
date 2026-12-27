public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionTool: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.FunctionTool.TypeValue
        public var name: String
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?
        public var deferLoading: Bool?

        public init(name: String, description: String? = nil, parameters: JSON? = nil, strict: Bool? = nil, deferLoading: Bool? = nil) {
            self.name = name
            self.description = description
            self.parameters = parameters
            self.strict = strict
            self.deferLoading = deferLoading
            self.type = .function
        }

        private init(type: Microsoft.Azure.OpenAI.FunctionTool.TypeValue, name: String, description: String?, parameters: JSON?, strict: Bool?, deferLoading: Bool?) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
            self.strict = strict
            self.deferLoading = deferLoading
        }
    }
}

extension Microsoft.Azure.OpenAI.FunctionTool.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FunctionTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
