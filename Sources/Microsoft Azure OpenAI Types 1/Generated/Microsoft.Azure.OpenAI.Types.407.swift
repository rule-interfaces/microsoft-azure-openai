public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartAudioInputAudio: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var format: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudioInputAudio.Format

        public init(data: String, format: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudioInputAudio.Format) {
            self.data = data
            self.format = format
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudioInputAudio.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wav": .wav
            case "mp3": .mp3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wav: "wav"
        case .mp3: "mp3"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudioInputAudio {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wav
        case mp3
        case other(String)
    }
}
