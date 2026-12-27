public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantsNamedToolChoice: Hashable, Sendable, JSON.Coded {
        public var type: Microsoft.Azure.OpenAI.AssistantsNamedToolChoice.TypeValue
        public var function: Microsoft.Azure.OpenAI.AssistantsNamedToolChoiceFunction?

        public init(type: Microsoft.Azure.OpenAI.AssistantsNamedToolChoice.TypeValue, function: Microsoft.Azure.OpenAI.AssistantsNamedToolChoiceFunction? = nil) {
            self.type = type
            self.function = function
        }
    }
}

extension Microsoft.Azure.OpenAI.AssistantsNamedToolChoice.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "function": .function
            case "code_interpreter": .codeInterpreter
            case "file_search": .fileSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .function: "function"
        case .codeInterpreter: "code_interpreter"
        case .fileSearch: "file_search"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.AssistantsNamedToolChoice {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case function
        case codeInterpreter
        case fileSearch
        case other(String)
    }
}
