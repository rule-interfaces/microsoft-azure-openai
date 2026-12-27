public import JSON

extension Microsoft.Azure.OpenAI {
    public enum IncludeEnum: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(Microsoft.Azure.OpenAI.IncludeEnum.Choice)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.IncludeEnum.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file_search_call.results": .fileSearchCallResults
            case "web_search_call.results": .webSearchCallResults
            case "web_search_call.action.sources": .webSearchCallActionSources
            case "message.input_image.image_url": .messageInputImageImageUrl
            case "computer_call_output.output.image_url": .computerCallOutputOutputImageUrl
            case "code_interpreter_call.outputs": .codeInterpreterCallOutputs
            case "reasoning.encrypted_content": .reasoningEncryptedContent
            case "message.output_text.logprobs": .messageOutputTextLogprobs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fileSearchCallResults: "file_search_call.results"
        case .webSearchCallResults: "web_search_call.results"
        case .webSearchCallActionSources: "web_search_call.action.sources"
        case .messageInputImageImageUrl: "message.input_image.image_url"
        case .computerCallOutputOutputImageUrl: "computer_call_output.output.image_url"
        case .codeInterpreterCallOutputs: "code_interpreter_call.outputs"
        case .reasoningEncryptedContent: "reasoning.encrypted_content"
        case .messageOutputTextLogprobs: "message.output_text.logprobs"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.IncludeEnum {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("file_search_call.results"),
                        .string("web_search_call.results"),
                        .string("web_search_call.action.sources"),
                        .string("message.input_image.image_url"),
                        .string("computer_call_output.output.image_url"),
                        .string("code_interpreter_call.outputs"),
                        .string("reasoning.encrypted_content"),
                        .string("message.output_text.logprobs"),
                    ].contains(json)
                {
                    return .choice(try Microsoft.Azure.OpenAI.IncludeEnum.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try Microsoft.Azure.OpenAI.IncludeEnum.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.IncludeEnum {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fileSearchCallResults
        case webSearchCallResults
        case webSearchCallActionSources
        case messageInputImageImageUrl
        case computerCallOutputOutputImageUrl
        case codeInterpreterCallOutputs
        case reasoningEncryptedContent
        case messageOutputTextLogprobs
        case other(String)
    }
}
