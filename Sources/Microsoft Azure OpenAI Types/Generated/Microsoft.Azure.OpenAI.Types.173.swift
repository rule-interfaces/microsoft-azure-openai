public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum ChatCompletionRequestUserMessageContentPart: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionRequestMessageContentPartImage(Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImage)
        indirect case chatCompletionRequestMessageContentPartAudio(Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudio)
        indirect case chatCompletionRequestMessageContentPartFile(Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartFile)
        indirect case chatCompletionRequestUserMessageContentPartChatCompletionRequestMessageContentPartText(
            Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessageContentPartChatCompletionRequestMessageContentPartText
        )
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessageContentPart {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("image_url") {
                    return .chatCompletionRequestMessageContentPartImage(try Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImage.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("input_audio") {
                    return .chatCompletionRequestMessageContentPartAudio(try Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudio.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("file") {
                    return .chatCompletionRequestMessageContentPartFile(try Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartFile.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text") {
                    return .chatCompletionRequestUserMessageContentPartChatCompletionRequestMessageContentPartText(
                        try Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessageContentPartChatCompletionRequestMessageContentPartText.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatCompletionRequestMessageContentPartImage(let value): try Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartImage.coder.json(value)
                case .chatCompletionRequestMessageContentPartAudio(let value): try Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartAudio.coder.json(value)
                case .chatCompletionRequestMessageContentPartFile(let value): try Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartFile.coder.json(value)

                case .chatCompletionRequestUserMessageContentPartChatCompletionRequestMessageContentPartText(let value):
                    try Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessageContentPartChatCompletionRequestMessageContentPartText.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}
