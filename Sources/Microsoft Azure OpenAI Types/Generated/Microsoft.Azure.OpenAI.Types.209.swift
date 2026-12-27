public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum OutputContent: Hashable, Sendable, JSON.Coded {
        indirect case outputContentOutputTextContent(Microsoft.Azure.OpenAI.OutputContentOutputTextContent)
        indirect case outputContentRefusalContent(Microsoft.Azure.OpenAI.OutputContentRefusalContent)
        indirect case outputContentReasoningTextContent(Microsoft.Azure.OpenAI.OutputContentReasoningTextContent)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.OutputContent {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") {
                    return .outputContentOutputTextContent(try Microsoft.Azure.OpenAI.OutputContentOutputTextContent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("refusal") { return .outputContentRefusalContent(try Microsoft.Azure.OpenAI.OutputContentRefusalContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning_text") {
                    return .outputContentReasoningTextContent(try Microsoft.Azure.OpenAI.OutputContentReasoningTextContent.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .outputContentOutputTextContent(let value): try Microsoft.Azure.OpenAI.OutputContentOutputTextContent.coder.json(value)
                case .outputContentRefusalContent(let value): try Microsoft.Azure.OpenAI.OutputContentRefusalContent.coder.json(value)
                case .outputContentReasoningTextContent(let value): try Microsoft.Azure.OpenAI.OutputContentReasoningTextContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
