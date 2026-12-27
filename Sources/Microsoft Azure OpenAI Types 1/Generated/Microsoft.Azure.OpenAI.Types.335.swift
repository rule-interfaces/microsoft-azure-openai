public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartFile: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartFile.TypeValue
        public var file: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartFileFile

        public init(file: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartFileFile) {
            self.file = file
            self.type = .file
        }

        private init(type: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartFile.TypeValue, file: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartFileFile) {
            self.type = type
            self.file = file
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartFile.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartFile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
