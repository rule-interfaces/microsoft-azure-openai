public import JSON
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    public enum AssistantsApiToolChoiceOption: Hashable, Sendable, JSON.Coded {
        indirect case choice(Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption.Choice)
        indirect case assistantsNamedToolChoice(Microsoft.Azure.OpenAI.AssistantsNamedToolChoice)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption.Choice {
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

extension Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption.Choice.coder.parse(json: json))
                }
                if json.isObject && Microsoft.Azure.OpenAI.has(json, ["type"]) { return .assistantsNamedToolChoice(try Microsoft.Azure.OpenAI.AssistantsNamedToolChoice.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption.Choice.coder.json(value)
                case .assistantsNamedToolChoice(let value): try Microsoft.Azure.OpenAI.AssistantsNamedToolChoice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.AssistantsApiToolChoiceOption {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}
