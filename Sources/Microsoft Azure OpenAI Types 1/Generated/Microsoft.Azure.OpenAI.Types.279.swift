public import JSON

extension Microsoft.Azure.OpenAI {
    public enum FunctionAndCustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        indirect case functionAndCustomToolCallOutputInputTextContent(Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputTextContent)
        indirect case functionAndCustomToolCallOutputInputImageContent(Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputImageContent)
        indirect case functionAndCustomToolCallOutputInputFileContent(Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputFileContent)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutput {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") {
                    return .functionAndCustomToolCallOutputInputTextContent(try Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputTextContent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("input_image") {
                    return .functionAndCustomToolCallOutputInputImageContent(try Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputImageContent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("input_file") {
                    return .functionAndCustomToolCallOutputInputFileContent(try Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputFileContent.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .functionAndCustomToolCallOutputInputTextContent(let value): try Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputTextContent.coder.json(value)
                case .functionAndCustomToolCallOutputInputImageContent(let value): try Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputImageContent.coder.json(value)
                case .functionAndCustomToolCallOutputInputFileContent(let value): try Microsoft.Azure.OpenAI.FunctionAndCustomToolCallOutputInputFileContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
