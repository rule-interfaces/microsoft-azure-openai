public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateResponseAudio: Hashable, Sendable, JSON.Coded {
        public var input: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseAudioInput?
        public var output: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseAudioOutput?

        public init(input: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseAudioInput? = nil, output: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseAudioOutput? = nil) {
            self.input = input
            self.output = output
        }
    }
}
