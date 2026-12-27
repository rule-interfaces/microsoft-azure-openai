public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudioInputAudio: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var format: Microsoft.Azure.OpenAI.InputAudioInputAudio.Format

        public init(data: String, format: Microsoft.Azure.OpenAI.InputAudioInputAudio.Format) {
            self.data = data
            self.format = format
        }
    }
}

extension Microsoft.Azure.OpenAI.InputAudioInputAudio.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mp3": .mp3
            case "wav": .wav
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mp3: "mp3"
        case .wav: "wav"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.InputAudioInputAudio {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mp3
        case wav
        case other(String)
    }
}
