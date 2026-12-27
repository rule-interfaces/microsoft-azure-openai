public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.InputAudio.TypeValue
        public var inputAudio: Microsoft.Azure.OpenAI.InputAudioInputAudio

        public init(inputAudio: Microsoft.Azure.OpenAI.InputAudioInputAudio) {
            self.inputAudio = inputAudio
            self.type = .inputAudio
        }

        private init(type: Microsoft.Azure.OpenAI.InputAudio.TypeValue, inputAudio: Microsoft.Azure.OpenAI.InputAudioInputAudio) {
            self.type = type
            self.inputAudio = inputAudio
        }
    }
}

extension Microsoft.Azure.OpenAI.InputAudio.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.InputAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}
