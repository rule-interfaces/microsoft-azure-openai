public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeTranscriptionSessionCreateResponse: Hashable, Sendable, JSON.Coded {
        public var clientSecret: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponseClientSecret
        public let type: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse.TypeValue
        public var modalities: [Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse.Modalities]?
        public var inputAudioFormat: String?
        public var inputAudioTranscription: Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse?
        public var turnDetection: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponseTurnDetection?

        public init(
            clientSecret: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponseClientSecret,
            modalities: [Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse.Modalities]? = nil,
            inputAudioFormat: String? = nil,
            inputAudioTranscription: Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse? = nil,
            turnDetection: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponseTurnDetection? = nil
        ) {
            self.clientSecret = clientSecret
            self.modalities = modalities
            self.inputAudioFormat = inputAudioFormat
            self.inputAudioTranscription = inputAudioTranscription
            self.turnDetection = turnDetection
            self.type = .transcription
        }

        private init(
            clientSecret: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponseClientSecret,
            type: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse.TypeValue,
            modalities: [Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse.Modalities]?,
            inputAudioFormat: String?,
            inputAudioTranscription: Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse?,
            turnDetection: Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponseTurnDetection?
        ) {
            self.clientSecret = clientSecret
            self.type = type
            self.modalities = modalities
            self.inputAudioFormat = inputAudioFormat
            self.inputAudioTranscription = inputAudioTranscription
            self.turnDetection = turnDetection
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse.Modalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "audio": .audio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .audio: "audio"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case audio
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.RealtimeTranscriptionSessionCreateResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcription
    }
}
