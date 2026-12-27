public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestUserMessage: Hashable, Sendable, JSON.Coded {
        public var content: Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessage.Content
        public let role: Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessage.Role
        public var name: String?

        public init(content: Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessage.Content, name: String? = nil) {
            self.content = content
            self.name = name
            self.role = .user
        }

        private init(content: Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessage.Content, role: Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessage.Role, name: String?) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessage.Content {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessageContentPart.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessageContentPart.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessage.Role {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessageContentPart])
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestUserMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
