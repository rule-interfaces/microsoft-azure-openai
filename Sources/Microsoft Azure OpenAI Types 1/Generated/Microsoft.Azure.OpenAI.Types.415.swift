public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallOutputExitOutcomeParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.FunctionShellCallOutputExitOutcomeParam.TypeValue
        public var exitCode: Int64

        public init(exitCode: Int64) {
            self.exitCode = exitCode
            self.type = .exit
        }

        private init(type: Microsoft.Azure.OpenAI.FunctionShellCallOutputExitOutcomeParam.TypeValue, exitCode: Int64) {
            self.type = type
            self.exitCode = exitCode
        }
    }
}

extension Microsoft.Azure.OpenAI.FunctionShellCallOutputExitOutcomeParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FunctionShellCallOutputExitOutcomeParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exit
    }
}
