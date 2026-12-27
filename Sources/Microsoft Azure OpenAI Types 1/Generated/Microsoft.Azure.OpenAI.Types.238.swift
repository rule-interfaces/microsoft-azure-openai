public import JSON

extension Microsoft.Azure.OpenAI {
    public enum ChatCompletionRequestAssistantMessageContentPart: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionRequestMessageContentPartRefusal(Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartRefusal)
        indirect case chatCompletionRequestAssistantMessageContentPartChatCompletionRequestMessageContentPartText(
            Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageContentPartChatCompletionRequestMessageContentPartText
        )
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageContentPart {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("refusal") {
                    return .chatCompletionRequestMessageContentPartRefusal(try Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartRefusal.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text") {
                    return .chatCompletionRequestAssistantMessageContentPartChatCompletionRequestMessageContentPartText(
                        try Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageContentPartChatCompletionRequestMessageContentPartText.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatCompletionRequestMessageContentPartRefusal(let value): try Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartRefusal.coder.json(value)

                case .chatCompletionRequestAssistantMessageContentPartChatCompletionRequestMessageContentPartText(let value):
                    try Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageContentPartChatCompletionRequestMessageContentPartText.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}
