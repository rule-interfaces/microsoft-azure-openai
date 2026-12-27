public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictionContent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.PredictionContent.TypeValue
        public var content: Microsoft.Azure.OpenAI.PredictionContent.Content

        public init(content: Microsoft.Azure.OpenAI.PredictionContent.Content) {
            self.content = content
            self.type = .content
        }

        private init(type: Microsoft.Azure.OpenAI.PredictionContent.TypeValue, content: Microsoft.Azure.OpenAI.PredictionContent.Content) {
            self.type = type
            self.content = content
        }
    }
}

extension Microsoft.Azure.OpenAI.PredictionContent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.PredictionContent.Content {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartText.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartText.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.PredictionContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case content
    }
}

extension Microsoft.Azure.OpenAI.PredictionContent {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartText])
        case other(JSON)
    }
}
