public import JSON

extension Microsoft.Azure.OpenAI {
    public enum CustomToolParamFormat: Hashable, Sendable, JSON.Coded {
        indirect case customTextFormatParam(Microsoft.Azure.OpenAI.CustomTextFormatParam)
        indirect case customGrammarFormatParam(Microsoft.Azure.OpenAI.CustomGrammarFormatParam)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.CustomToolParamFormat {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("grammar") { return .customGrammarFormatParam(try Microsoft.Azure.OpenAI.CustomGrammarFormatParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .customTextFormatParam(try Microsoft.Azure.OpenAI.CustomTextFormatParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customTextFormatParam(let value): try Microsoft.Azure.OpenAI.CustomTextFormatParam.coder.json(value)
                case .customGrammarFormatParam(let value): try Microsoft.Azure.OpenAI.CustomGrammarFormatParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
