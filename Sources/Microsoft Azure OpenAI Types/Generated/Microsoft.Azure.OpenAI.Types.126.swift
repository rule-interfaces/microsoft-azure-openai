public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellToolParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.FunctionShellToolParam.TypeValue
        public var environment: Microsoft.Azure.OpenAI.FunctionShellToolParamEnvironment?

        public init(environment: Microsoft.Azure.OpenAI.FunctionShellToolParamEnvironment? = nil) {
            self.environment = environment
            self.type = .shell
        }

        private init(type: Microsoft.Azure.OpenAI.FunctionShellToolParam.TypeValue, environment: Microsoft.Azure.OpenAI.FunctionShellToolParamEnvironment?) {
            self.type = type
            self.environment = environment
        }
    }
}

extension Microsoft.Azure.OpenAI.FunctionShellToolParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FunctionShellToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shell
    }
}
