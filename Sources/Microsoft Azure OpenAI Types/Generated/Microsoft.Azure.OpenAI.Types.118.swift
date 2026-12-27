public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeTranscriptionSessionCreateRequestGA: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGA.TypeValue
        public var audio: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGAAudio?
        public var include: [String]?

        public init(audio: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGAAudio? = nil, include: [String]? = nil) {
            self.audio = audio
            self.include = include
            self.type = .transcription
        }

        private init(
            type: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGA.TypeValue,
            audio: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGAAudio?,
            include: [String]?
        ) {
            self.type = type
            self.audio = audio
            self.include = include
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGA.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateRequestGA {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcription
    }
}
