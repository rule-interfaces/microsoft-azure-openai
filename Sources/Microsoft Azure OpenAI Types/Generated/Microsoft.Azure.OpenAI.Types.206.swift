public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum Filters: Hashable, Sendable, JSON.Coded {
        indirect case comparisonFilter(Microsoft.Azure.OpenAI.ComparisonFilter)
        indirect case compoundFilter(Microsoft.Azure.OpenAI.CompoundFilter)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.Filters {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["type", "key", "value"]) { return .comparisonFilter(try Microsoft.Azure.OpenAI.ComparisonFilter.coder.parse(json: json)) }
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["type", "filters"]) { return .compoundFilter(try Microsoft.Azure.OpenAI.CompoundFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .comparisonFilter(let value): try Microsoft.Azure.OpenAI.ComparisonFilter.coder.json(value)
                case .compoundFilter(let value): try Microsoft.Azure.OpenAI.CompoundFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
