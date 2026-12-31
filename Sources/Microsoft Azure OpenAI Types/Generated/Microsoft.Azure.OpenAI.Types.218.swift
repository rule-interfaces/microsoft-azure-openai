public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum EvalItemContentItem: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case any(Microsoft.Azure.OpenAI.EvalItemContentItemObject)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.EvalItemContentItem {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .any(try Microsoft.Azure.OpenAI.EvalItemContentItemObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .any(let value): try Microsoft.Azure.OpenAI.EvalItemContentItemObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
