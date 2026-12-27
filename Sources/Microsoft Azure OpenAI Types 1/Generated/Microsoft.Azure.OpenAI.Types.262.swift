public import JSON

extension Microsoft.Azure.OpenAI {
    public enum InputContent: Hashable, Sendable, JSON.Coded {
        indirect case inputContentInputTextContent(Microsoft.Azure.OpenAI.InputContentInputTextContent)
        indirect case inputContentInputImageContent(Microsoft.Azure.OpenAI.InputContentInputImageContent)
        indirect case inputContentInputFileContent(Microsoft.Azure.OpenAI.InputContentInputFileContent)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.InputContent {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputContentInputTextContent(try Microsoft.Azure.OpenAI.InputContentInputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputContentInputImageContent(try Microsoft.Azure.OpenAI.InputContentInputImageContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputContentInputFileContent(try Microsoft.Azure.OpenAI.InputContentInputFileContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputContentInputTextContent(let value): try Microsoft.Azure.OpenAI.InputContentInputTextContent.coder.json(value)
                case .inputContentInputImageContent(let value): try Microsoft.Azure.OpenAI.InputContentInputImageContent.coder.json(value)
                case .inputContentInputFileContent(let value): try Microsoft.Azure.OpenAI.InputContentInputFileContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
