public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum CreateChatCompletionRequestResponseFormat: Hashable, Sendable, JSON.Coded {
        indirect case responseFormatJsonSchema(Microsoft.Azure.OpenAI.ResponseFormatJsonSchema)
        indirect case createChatCompletionRequestResponseFormatResponseFormatText(Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormatResponseFormatText)
        indirect case createChatCompletionRequestResponseFormatResponseFormatJsonObject(Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormatResponseFormatJsonObject)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormat {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .responseFormatJsonSchema(try Microsoft.Azure.OpenAI.ResponseFormatJsonSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") {
                    return .createChatCompletionRequestResponseFormatResponseFormatText(try Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormatResponseFormatText.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("json_object") {
                    return .createChatCompletionRequestResponseFormatResponseFormatJsonObject(
                        try Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormatResponseFormatJsonObject.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .responseFormatJsonSchema(let value): try Microsoft.Azure.OpenAI.ResponseFormatJsonSchema.coder.json(value)
                case .createChatCompletionRequestResponseFormatResponseFormatText(let value): try Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormatResponseFormatText.coder.json(value)

                case .createChatCompletionRequestResponseFormatResponseFormatJsonObject(let value):
                    try Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormatResponseFormatJsonObject.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}
