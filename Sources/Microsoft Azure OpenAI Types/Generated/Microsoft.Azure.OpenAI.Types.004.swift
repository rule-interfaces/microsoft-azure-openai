public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatCompletionRequestAudio: Hashable, Sendable, JSON.Coded {
        public var voice: Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice
        public var format: Microsoft.Azure.OpenAI.CreateChatCompletionRequestAudio.Format

        public init(voice: Microsoft.Azure.OpenAI.VoiceIdsOrCustomVoice, format: Microsoft.Azure.OpenAI.CreateChatCompletionRequestAudio.Format) {
            self.voice = voice
            self.format = format
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionRequestAudio.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wav": .wav
            case "aac": .aac
            case "mp3": .mp3
            case "flac": .flac
            case "opus": .opus
            case "pcm16": .pcm16
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wav: "wav"
        case .aac: "aac"
        case .mp3: "mp3"
        case .flac: "flac"
        case .opus: "opus"
        case .pcm16: "pcm16"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionRequestAudio {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wav
        case aac
        case mp3
        case flac
        case opus
        case pcm16
        case other(String)
    }
}
