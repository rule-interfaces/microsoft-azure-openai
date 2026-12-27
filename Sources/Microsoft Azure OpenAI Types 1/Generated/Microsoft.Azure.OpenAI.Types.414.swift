public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputTimeoutOutcomeParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.FunctionShellCallOutputTimeoutOutcomeParam.TypeValue

        public init() {
            self.type = .timeout
        }

        private init(type: Microsoft.Azure.OpenAI.FunctionShellCallOutputTimeoutOutcomeParam.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.FunctionShellCallOutputTimeoutOutcomeParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FunctionShellCallOutputTimeoutOutcomeParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeout
    }
}
