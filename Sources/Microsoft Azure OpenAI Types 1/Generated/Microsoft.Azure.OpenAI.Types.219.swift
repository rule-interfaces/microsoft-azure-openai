public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolsCode: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.AssistantToolsCode.TypeValue

        public init() {
            self.type = .codeInterpreter
        }

        private init(type: Microsoft.Azure.OpenAI.AssistantToolsCode.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.AssistantToolsCode.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.AssistantToolsCode {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreter = "code_interpreter"
    }
}
