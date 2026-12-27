public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestToolMessage: Hashable, Sendable, JSON.Coded {
        public let role: Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessage.Role
        public var content: Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessage.Content
        public var toolCallId: String

        public init(content: Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessage.Content, toolCallId: String) {
            self.content = content
            self.toolCallId = toolCallId
            self.role = .tool
        }

        private init(role: Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessage.Role, content: Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessage.Content, toolCallId: String) {
            self.role = role
            self.content = content
            self.toolCallId = toolCallId
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessage.Role {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessage.Content {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessageContentPart.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessageContentPart.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tool
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.ChatCompletionRequestToolMessageContentPart])
        case other(JSON)
    }
}
