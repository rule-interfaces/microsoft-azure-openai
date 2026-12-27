public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartImage: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImage.TypeValue
        public var imageUrl: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImageImageUrl

        public init(imageUrl: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImageImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(type: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImage.TypeValue, imageUrl: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImageImageUrl) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImage.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}
