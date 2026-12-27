public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunObjectRequiredActionSubmitToolOutputs: Hashable, Sendable, JSON.Coded {
        public var toolCalls: [Microsoft.Azure.OpenAI.RunToolCallObject]

        public init(toolCalls: [Microsoft.Azure.OpenAI.RunToolCallObject]) {
            self.toolCalls = toolCalls
        }
    }
}
