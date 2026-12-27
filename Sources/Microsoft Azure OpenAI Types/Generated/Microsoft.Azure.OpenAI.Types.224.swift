public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsFunctionObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFunctionObject.TypeValue
        public var function: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFunctionObjectFunction

        public init(id: String, function: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFunctionObjectFunction) {
            self.id = id
            self.function = function
            self.type = .function
        }

        private init(id: String, type: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFunctionObject.TypeValue, function: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFunctionObjectFunction) {
            self.id = id
            self.type = type
            self.function = function
        }
    }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFunctionObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsFunctionObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
