public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionShellCallItemParamEnvironmentLocalEnvironmentParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentLocalEnvironmentParam.TypeValue
        public var skills: [Microsoft.Azure.OpenAI.LocalSkillParam]?

        public init(skills: [Microsoft.Azure.OpenAI.LocalSkillParam]? = nil) {
            self.skills = skills
            self.type = .local
        }

        private init(type: Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentLocalEnvironmentParam.TypeValue, skills: [Microsoft.Azure.OpenAI.LocalSkillParam]?) {
            self.type = type
            self.skills = skills
        }
    }
}

extension Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentLocalEnvironmentParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FunctionShellCallItemParamEnvironmentLocalEnvironmentParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case local
    }
}
