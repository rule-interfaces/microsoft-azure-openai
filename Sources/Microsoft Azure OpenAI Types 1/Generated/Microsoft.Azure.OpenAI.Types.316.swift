public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionToolParam: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Microsoft.Azure.OpenAI.FunctionToolParam.TypeValue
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

        private init(name: String, type: Microsoft.Azure.OpenAI.FunctionToolParam.TypeValue, description: String?, parameters: JSON?, strict: Bool?, deferLoading: Bool?) {
            self.name = name
            self.type = type
            self.description = description
            self.parameters = parameters
            self.strict = strict
            self.deferLoading = deferLoading
        }
    }
}

extension Microsoft.Azure.OpenAI.FunctionToolParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FunctionToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
