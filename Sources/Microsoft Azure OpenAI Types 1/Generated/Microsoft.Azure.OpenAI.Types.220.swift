public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolsFunction: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.AssistantToolsFunction.TypeValue
        public var function: Microsoft.Azure.OpenAI.FunctionObject

        public init(function: Microsoft.Azure.OpenAI.FunctionObject) {
            self.function = function
            self.type = .function
        }

        private init(type: Microsoft.Azure.OpenAI.AssistantToolsFunction.TypeValue, function: Microsoft.Azure.OpenAI.FunctionObject) {
            self.type = type
            self.function = function
        }
    }
}

extension Microsoft.Azure.OpenAI.AssistantToolsFunction.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.AssistantToolsFunction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
