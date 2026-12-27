public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestDeveloperMessage: Hashable, Sendable, JSON.Coded {
        public var content: Microsoft.Azure.OpenAI.ChatCompletionRequestDeveloperMessage.Content
        public let role: Microsoft.Azure.OpenAI.ChatCompletionRequestDeveloperMessage.Role
        public var name: String?

        public init(content: Microsoft.Azure.OpenAI.ChatCompletionRequestDeveloperMessage.Content, name: String? = nil) {
            self.content = content
            self.name = name
            self.role = .developer
        }

        private init(content: Microsoft.Azure.OpenAI.ChatCompletionRequestDeveloperMessage.Content, role: Microsoft.Azure.OpenAI.ChatCompletionRequestDeveloperMessage.Role, name: String?) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestDeveloperMessage.Content {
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

extension Microsoft.Azure.OpenAI.ChatCompletionRequestDeveloperMessage.Role {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestDeveloperMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartText])
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestDeveloperMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case developer
    }
}
