public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolChatCompletionsCustom: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var format: Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustom.Format?

        public init(name: String, description: String? = nil, format: Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustom.Format? = nil) {
            self.name = name
            self.description = description
            self.format = format
        }
    }
}

extension Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustom.Format {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("grammar") {
                    return .customToolChatCompletionsCustomFormatGrammar(try Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammar.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text") {
                    return .customToolChatCompletionsCustomFormatText(try Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatText.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customToolChatCompletionsCustomFormatText(let value): try Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatText.coder.json(value)
                case .customToolChatCompletionsCustomFormatGrammar(let value): try Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammar.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustom {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case customToolChatCompletionsCustomFormatText(Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatText)
        indirect case customToolChatCompletionsCustomFormatGrammar(Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustomFormatGrammar)
        case other(JSON)
    }
}
