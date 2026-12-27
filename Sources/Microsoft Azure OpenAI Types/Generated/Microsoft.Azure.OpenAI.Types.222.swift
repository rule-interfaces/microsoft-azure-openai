public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsCodeObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObject.TypeValue
        public var codeInterpreter: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObjectCodeInterpreter

        public init(id: String, codeInterpreter: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObjectCodeInterpreter) {
            self.id = id
            self.codeInterpreter = codeInterpreter
            self.type = .codeInterpreter
        }

        private init(id: String, type: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObject.TypeValue, codeInterpreter: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObjectCodeInterpreter) {
            self.id = id
            self.type = type
            self.codeInterpreter = codeInterpreter
        }
    }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreter = "code_interpreter"
    }
}
