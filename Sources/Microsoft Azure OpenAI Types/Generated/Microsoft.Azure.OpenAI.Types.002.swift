public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum ChatCompletionRequestMessage: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionRequestAssistantMessage(Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage)
        indirect case chatCompletionRequestDeveloperMessage(Microsoft.Azure.OpenAI.ChatCompletionRequestDeveloperMessage)
        indirect case chatCompletionRequestFunctionMessage(Microsoft.Azure.OpenAI.ChatCompletionRequestFunctionMessage)
        indirect case chatCompletionRequestSystemMessage(Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessage)
        indirect case chatCompletionRequestUserMessage(Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessage)
        indirect case chatCompletionRequestToolMessage(Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessage)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessage {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["role"] == .string("tool") { return .chatCompletionRequestToolMessage(try Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessage.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("developer") {
                    return .chatCompletionRequestDeveloperMessage(try Microsoft.Azure.OpenAI.ChatCompletionRequestDeveloperMessage.coder.parse(json: json))
                }
                if json.isObject && json["role"] == .string("function") {
                    return .chatCompletionRequestFunctionMessage(try Microsoft.Azure.OpenAI.ChatCompletionRequestFunctionMessage.coder.parse(json: json))
                }
                if json.isObject && json["role"] == .string("system") {
                    return .chatCompletionRequestSystemMessage(try Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessage.coder.parse(json: json))
                }
                if json.isObject && json["role"] == .string("user") { return .chatCompletionRequestUserMessage(try Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessage.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("assistant") {
                    return .chatCompletionRequestAssistantMessage(try Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatCompletionRequestAssistantMessage(let value): try Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.coder.json(value)
                case .chatCompletionRequestDeveloperMessage(let value): try Microsoft.Azure.OpenAI.ChatCompletionRequestDeveloperMessage.coder.json(value)
                case .chatCompletionRequestFunctionMessage(let value): try Microsoft.Azure.OpenAI.ChatCompletionRequestFunctionMessage.coder.json(value)
                case .chatCompletionRequestSystemMessage(let value): try Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessage.coder.json(value)
                case .chatCompletionRequestUserMessage(let value): try Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessage.coder.json(value)
                case .chatCompletionRequestToolMessage(let value): try Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
