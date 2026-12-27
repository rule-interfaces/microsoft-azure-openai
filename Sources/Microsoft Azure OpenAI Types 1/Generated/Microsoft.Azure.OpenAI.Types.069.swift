public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestSystemMessage: Hashable, Sendable, JSON.Coded {
        public var content: Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessage.Content
        public let role: Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessage.Role
        public var name: String?

        public init(content: Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessage.Content, name: String? = nil) {
            self.content = content
            self.name = name
            self.role = .system
        }

        private init(content: Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessage.Content, role: Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessage.Role, name: String?) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessage.Content {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessageContentPart.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessageContentPart.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessage.Role {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessageContentPart])
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestSystemMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}
