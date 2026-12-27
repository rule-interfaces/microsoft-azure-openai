public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateRequestGAAudio: Hashable, Sendable, JSON.Coded {
        public var input: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudioInput?
        public var output: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudioOutput?

        public init(input: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudioInput? = nil, output: Microsoft.Azure.OpenAI.RealtimeSessionCreateRequestGAAudioOutput? = nil) {
            self.input = input
            self.output = output
        }
    }
}
