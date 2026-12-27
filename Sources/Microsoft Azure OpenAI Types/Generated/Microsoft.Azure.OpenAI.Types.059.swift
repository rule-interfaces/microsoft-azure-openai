public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum AssistantsApiResponseFormatOption: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case responseFormatText(Microsoft.Azure.OpenAI.ResponseFormatText)
        indirect case responseFormatJsonObject(Microsoft.Azure.OpenAI.ResponseFormatJsonObject)
        indirect case responseFormatJsonSchema(Microsoft.Azure.OpenAI.ResponseFormatJsonSchema)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.AssistantsApiResponseFormatOption {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .responseFormatJsonSchema(try Microsoft.Azure.OpenAI.ResponseFormatJsonSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .responseFormatText(try Microsoft.Azure.OpenAI.ResponseFormatText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("json_object") { return .responseFormatJsonObject(try Microsoft.Azure.OpenAI.ResponseFormatJsonObject.coder.parse(json: json)) }
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .responseFormatText(let value): try Microsoft.Azure.OpenAI.ResponseFormatText.coder.json(value)
                case .responseFormatJsonObject(let value): try Microsoft.Azure.OpenAI.ResponseFormatJsonObject.coder.json(value)
                case .responseFormatJsonSchema(let value): try Microsoft.Azure.OpenAI.ResponseFormatJsonSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
