public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartAudio: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudio.TypeValue
        public var inputAudio: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudioInputAudio

        public init(inputAudio: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudioInputAudio) {
            self.inputAudio = inputAudio
            self.type = .inputAudio
        }

        private init(type: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudio.TypeValue, inputAudio: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudioInputAudio) {
            self.type = type
            self.inputAudio = inputAudio
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudio.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}
