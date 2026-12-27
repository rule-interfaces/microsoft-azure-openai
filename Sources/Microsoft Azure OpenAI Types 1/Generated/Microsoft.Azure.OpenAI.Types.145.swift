public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAudioTranscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var model: Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse.Model?
        public var language: String?
        public var prompt: String?

        public init(model: Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse.Model? = nil, language: String? = nil, prompt: String? = nil) {
            self.model = model
            self.language = language
            self.prompt = prompt
        }
    }
}

extension Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse.Model.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "whisper-1": .whisper1
            case "gpt-4o-mini-transcribe": .gpt4OMiniTranscribe
            case "gpt-4o-mini-transcribe-2025-12-15": .gpt4OMiniTranscribe20251215
            case "gpt-4o-transcribe": .gpt4OTranscribe
            case "gpt-4o-transcribe-diarize": .gpt4OTranscribeDiarize
            case "gpt-realtime-whisper": .gptRealtimeWhisper
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .whisper1: "whisper-1"
        case .gpt4OMiniTranscribe: "gpt-4o-mini-transcribe"
        case .gpt4OMiniTranscribe20251215: "gpt-4o-mini-transcribe-2025-12-15"
        case .gpt4OTranscribe: "gpt-4o-transcribe"
        case .gpt4OTranscribeDiarize: "gpt-4o-transcribe-diarize"
        case .gptRealtimeWhisper: "gpt-realtime-whisper"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse.Model {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("whisper-1"),
                        .string("gpt-4o-mini-transcribe"),
                        .string("gpt-4o-mini-transcribe-2025-12-15"),
                        .string("gpt-4o-transcribe"),
                        .string("gpt-4o-transcribe-diarize"),
                        .string("gpt-realtime-whisper"),
                    ].contains(json)
                {
                    return .choice(try Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse.Model.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case whisper1
        case gpt4OMiniTranscribe
        case gpt4OMiniTranscribe20251215
        case gpt4OTranscribe
        case gpt4OTranscribeDiarize
        case gptRealtimeWhisper
        case other(String)
    }
}

extension Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(Microsoft.Azure.OpenAI.OpenAIAudioTranscriptionResponse.Model.Choice)
        case other(JSON)
    }
}
