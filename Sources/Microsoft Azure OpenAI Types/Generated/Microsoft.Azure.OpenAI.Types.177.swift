public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum OutputMessageContent: Hashable, Sendable, JSON.Coded {
        indirect case outputMessageContentOutputTextContent(Microsoft.Azure.OpenAI.OutputMessageContentOutputTextContent)
        indirect case outputMessageContentRefusalContent(Microsoft.Azure.OpenAI.OutputMessageContentRefusalContent)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.OutputMessageContent {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") {
                    return .outputMessageContentOutputTextContent(try Microsoft.Azure.OpenAI.OutputMessageContentOutputTextContent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("refusal") {
                    return .outputMessageContentRefusalContent(try Microsoft.Azure.OpenAI.OutputMessageContentRefusalContent.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .outputMessageContentOutputTextContent(let value): try Microsoft.Azure.OpenAI.OutputMessageContentOutputTextContent.coder.json(value)
                case .outputMessageContentRefusalContent(let value): try Microsoft.Azure.OpenAI.OutputMessageContentRefusalContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
