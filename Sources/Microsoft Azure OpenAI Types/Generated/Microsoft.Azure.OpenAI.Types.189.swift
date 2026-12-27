public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeTranscriptionSessionCreateRequestGAAudio: Hashable, Sendable, JSON.Coded {
        public var input: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGAAudioInput?

        public init(input: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGAAudioInput? = nil) {
            self.input = input
        }
    }
}
