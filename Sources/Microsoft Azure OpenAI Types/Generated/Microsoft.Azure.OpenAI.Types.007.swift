public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum ChatCompletionToolChoiceOption: Hashable, Sendable, JSON.Coded {
        indirect case choice(Microsoft.Azure.OpenAI.ChatCompletionToolChoiceOption.Choice)
        indirect case chatCompletionAllowedToolsChoice(Microsoft.Azure.OpenAI.ChatCompletionAllowedToolsChoice)
        indirect case chatCompletionNamedToolChoice(Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoice)
        indirect case chatCompletionNamedToolChoiceCustom(Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceCustom)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionToolChoiceOption.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionToolChoiceOption {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("allowed_tools") {
                    return .chatCompletionAllowedToolsChoice(try Microsoft.Azure.OpenAI.ChatCompletionAllowedToolsChoice.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("function") { return .chatCompletionNamedToolChoice(try Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoice.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") {
                    return .chatCompletionNamedToolChoiceCustom(try Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceCustom.coder.parse(json: json))
                }
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try Microsoft.Azure.OpenAI.ChatCompletionToolChoiceOption.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Microsoft.Azure.OpenAI.ChatCompletionToolChoiceOption.Choice.coder.json(value)
                case .chatCompletionAllowedToolsChoice(let value): try Microsoft.Azure.OpenAI.ChatCompletionAllowedToolsChoice.coder.json(value)
                case .chatCompletionNamedToolChoice(let value): try Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoice.coder.json(value)
                case .chatCompletionNamedToolChoiceCustom(let value): try Microsoft.Azure.OpenAI.ChatCompletionNamedToolChoiceCustom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionToolChoiceOption {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}
