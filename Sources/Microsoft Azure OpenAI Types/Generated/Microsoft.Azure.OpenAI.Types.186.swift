public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum EvalItemContent: Hashable, Sendable, JSON.Coded {
        indirect case any(Microsoft.Azure.OpenAI.EvalItemContentItem)
        indirect case list([Microsoft.Azure.OpenAI.EvalItemContentItem])
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.EvalItemContent {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isObject { return .any(try Microsoft.Azure.OpenAI.EvalItemContentItem.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.EvalItemContentItem.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Microsoft.Azure.OpenAI.EvalItemContentItem.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.EvalItemContentItem.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
