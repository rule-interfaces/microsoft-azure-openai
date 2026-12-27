public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateResponseAudioInput: Hashable, Sendable, JSON.Coded {
        public var format: Microsoft.Azure.OpenAI.RealtimeAudioFormats?
        public var transcription: Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse?
        public var noiseReduction: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseAudioInputNoiseReduction?
        public var turnDetection: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseAudioInputTurnDetection?

        public init(
            format: Microsoft.Azure.OpenAI.RealtimeAudioFormats? = nil,
            transcription: Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse? = nil,
            noiseReduction: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseAudioInputNoiseReduction? = nil,
            turnDetection: Microsoft.Azure.OpenAI.RealtimeSessionCreateResponseAudioInputTurnDetection? = nil
        ) {
            self.format = format
            self.transcription = transcription
            self.noiseReduction = noiseReduction
            self.turnDetection = turnDetection
        }
    }
}
