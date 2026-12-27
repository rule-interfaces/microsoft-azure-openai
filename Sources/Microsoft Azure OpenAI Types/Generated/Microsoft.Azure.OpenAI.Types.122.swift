public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum TextResponseFormatConfiguration: Hashable, Sendable, JSON.Coded {
        indirect case textResponseFormatJsonSchema(Microsoft.Azure.OpenAI.TextResponseFormatJsonSchema)
        indirect case textResponseFormatConfigurationResponseFormatText(Microsoft.Azure.OpenAI.TextResponseFormatConfigurationResponseFormatText)
        indirect case textResponseFormatConfigurationResponseFormatJsonObject(Microsoft.Azure.OpenAI.TextResponseFormatConfigurationResponseFormatJsonObject)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.TextResponseFormatConfiguration {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .textResponseFormatJsonSchema(try Microsoft.Azure.OpenAI.TextResponseFormatJsonSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") {
                    return .textResponseFormatConfigurationResponseFormatText(try Microsoft.Azure.OpenAI.TextResponseFormatConfigurationResponseFormatText.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("json_object") {
                    return .textResponseFormatConfigurationResponseFormatJsonObject(try Microsoft.Azure.OpenAI.TextResponseFormatConfigurationResponseFormatJsonObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textResponseFormatJsonSchema(let value): try Microsoft.Azure.OpenAI.TextResponseFormatJsonSchema.coder.json(value)
                case .textResponseFormatConfigurationResponseFormatText(let value): try Microsoft.Azure.OpenAI.TextResponseFormatConfigurationResponseFormatText.coder.json(value)
                case .textResponseFormatConfigurationResponseFormatJsonObject(let value): try Microsoft.Azure.OpenAI.TextResponseFormatConfigurationResponseFormatJsonObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
