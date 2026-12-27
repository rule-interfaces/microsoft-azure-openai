public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeTranscriptionSessionCreateRequestGAAudioInput: Hashable, Sendable, JSON.Coded {
        public var format: Microsoft.Azure.OpenAI.RealtimeAudioFormats?
        public var transcription: Microsoft.Azure.OpenAI.AudioTranscription?
        public var noiseReduction: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGAAudioInputNoiseReduction?
        public var turnDetection: Microsoft.Azure.OpenAI.RealtimeTurnDetection?

        public init(
            format: Microsoft.Azure.OpenAI.RealtimeAudioFormats? = nil,
            transcription: Microsoft.Azure.OpenAI.AudioTranscription? = nil,
            noiseReduction: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGAAudioInputNoiseReduction? = nil,
            turnDetection: Microsoft.Azure.OpenAI.RealtimeTurnDetection? = nil
        ) {
            self.format = format
            self.transcription = transcription
            self.noiseReduction = noiseReduction
            self.turnDetection = turnDetection
        }
    }
}
