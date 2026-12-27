public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum MessageContent: Hashable, Sendable, JSON.Coded {
        indirect case textContent(Microsoft.Azure.OpenAI.TextContent)
        indirect case computerScreenshotContent(Microsoft.Azure.OpenAI.ComputerScreenshotContent)
        indirect case messageContentInputTextContent(Microsoft.Azure.OpenAI.MessageContentInputTextContent)
        indirect case messageContentOutputTextContent(Microsoft.Azure.OpenAI.MessageContentOutputTextContent)
        indirect case messageContentReasoningTextContent(Microsoft.Azure.OpenAI.MessageContentReasoningTextContent)
        indirect case messageContentRefusalContent(Microsoft.Azure.OpenAI.MessageContentRefusalContent)
        indirect case messageContentInputImageContent(Microsoft.Azure.OpenAI.MessageContentInputImageContent)
        indirect case messageContentInputFileContent(Microsoft.Azure.OpenAI.MessageContentInputFileContent)
        indirect case summaryTextContent(Microsoft.Azure.OpenAI.SummaryTextContent)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.MessageContent {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") {
                    return .messageContentOutputTextContent(try Microsoft.Azure.OpenAI.MessageContentOutputTextContent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text") { return .textContent(try Microsoft.Azure.OpenAI.TextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_screenshot") { return .computerScreenshotContent(try Microsoft.Azure.OpenAI.ComputerScreenshotContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_text") { return .messageContentInputTextContent(try Microsoft.Azure.OpenAI.MessageContentInputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning_text") {
                    return .messageContentReasoningTextContent(try Microsoft.Azure.OpenAI.MessageContentReasoningTextContent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("refusal") { return .messageContentRefusalContent(try Microsoft.Azure.OpenAI.MessageContentRefusalContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") {
                    return .messageContentInputImageContent(try Microsoft.Azure.OpenAI.MessageContentInputImageContent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("summary_text") { return .summaryTextContent(try Microsoft.Azure.OpenAI.SummaryTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .messageContentInputFileContent(try Microsoft.Azure.OpenAI.MessageContentInputFileContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textContent(let value): try Microsoft.Azure.OpenAI.TextContent.coder.json(value)
                case .computerScreenshotContent(let value): try Microsoft.Azure.OpenAI.ComputerScreenshotContent.coder.json(value)
                case .messageContentInputTextContent(let value): try Microsoft.Azure.OpenAI.MessageContentInputTextContent.coder.json(value)
                case .messageContentOutputTextContent(let value): try Microsoft.Azure.OpenAI.MessageContentOutputTextContent.coder.json(value)
                case .messageContentReasoningTextContent(let value): try Microsoft.Azure.OpenAI.MessageContentReasoningTextContent.coder.json(value)
                case .messageContentRefusalContent(let value): try Microsoft.Azure.OpenAI.MessageContentRefusalContent.coder.json(value)
                case .messageContentInputImageContent(let value): try Microsoft.Azure.OpenAI.MessageContentInputImageContent.coder.json(value)
                case .messageContentInputFileContent(let value): try Microsoft.Azure.OpenAI.MessageContentInputFileContent.coder.json(value)
                case .summaryTextContent(let value): try Microsoft.Azure.OpenAI.SummaryTextContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
