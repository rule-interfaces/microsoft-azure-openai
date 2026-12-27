public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsObject: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsObject.TypeValue
        public var toolCalls: [Microsoft.Azure.OpenAI.RunStepDetailsToolCall]

        public init(toolCalls: [Microsoft.Azure.OpenAI.RunStepDetailsToolCall]) {
            self.toolCalls = toolCalls
            self.type = .toolCalls
        }

        private init(type: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsObject.TypeValue, toolCalls: [Microsoft.Azure.OpenAI.RunStepDetailsToolCall]) {
            self.type = type
            self.toolCalls = toolCalls
        }
    }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolCalls = "tool_calls"
    }
}
