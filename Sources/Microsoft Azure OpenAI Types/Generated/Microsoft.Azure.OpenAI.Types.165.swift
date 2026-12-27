public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunObjectRequiredAction: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RunObjectRequiredAction.TypeValue
        public var submitToolOutputs: Microsoft.Azure.OpenAI.RunObjectRequiredActionSubmitToolOutputs

        public init(submitToolOutputs: Microsoft.Azure.OpenAI.RunObjectRequiredActionSubmitToolOutputs) {
            self.submitToolOutputs = submitToolOutputs
            self.type = .submitToolOutputs
        }

        private init(type: Microsoft.Azure.OpenAI.RunObjectRequiredAction.TypeValue, submitToolOutputs: Microsoft.Azure.OpenAI.RunObjectRequiredActionSubmitToolOutputs) {
            self.type = type
            self.submitToolOutputs = submitToolOutputs
        }
    }
}

extension Microsoft.Azure.OpenAI.RunObjectRequiredAction.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RunObjectRequiredAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case submitToolOutputs = "submit_tool_outputs"
    }
}
