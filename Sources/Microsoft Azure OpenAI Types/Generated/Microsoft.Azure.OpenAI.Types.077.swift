public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestAssistantMessage: Hashable, Sendable, JSON.Coded {
        public let role: Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.Role
        public var content: Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.Content?
        public var refusal: String?
        public var name: String?
        public var audio: Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageAudio?
        public var toolCalls: [Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.ToolCalls]?
        public var functionCall: Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageFunctionCall?

        public init(
            content: Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.Content? = nil,
            refusal: String? = nil,
            name: String? = nil,
            audio: Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageAudio? = nil,
            toolCalls: [Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.ToolCalls]? = nil,
            functionCall: Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageFunctionCall? = nil
        ) {
            self.content = content
            self.refusal = refusal
            self.name = name
            self.audio = audio
            self.toolCalls = toolCalls
            self.functionCall = functionCall
            self.role = .assistant
        }

        private init(
            role: Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.Role,
            content: Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.Content?,
            refusal: String?,
            name: String?,
            audio: Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageAudio?,
            toolCalls: [Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.ToolCalls]?,
            functionCall: Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageFunctionCall?
        ) {
            self.role = role
            self.content = content
            self.refusal = refusal
            self.name = name
            self.audio = audio
            self.toolCalls = toolCalls
            self.functionCall = functionCall
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.Content {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageContentPart.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageContentPart.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.Role {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage.ToolCalls {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .chatCompletionMessageToolCall(try Microsoft.Azure.OpenAI.ChatCompletionMessageToolCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") {
                    return .chatCompletionMessageCustomToolCall(try Microsoft.Azure.OpenAI.ChatCompletionMessageCustomToolCall.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatCompletionMessageToolCall(let value): try Microsoft.Azure.OpenAI.ChatCompletionMessageToolCall.coder.json(value)
                case .chatCompletionMessageCustomToolCall(let value): try Microsoft.Azure.OpenAI.ChatCompletionMessageCustomToolCall.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessageContentPart])
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestAssistantMessage {
    public enum ToolCalls: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionMessageToolCall(Microsoft.Azure.OpenAI.ChatCompletionMessageToolCall)
        indirect case chatCompletionMessageCustomToolCall(Microsoft.Azure.OpenAI.ChatCompletionMessageCustomToolCall)
        case other(JSON)
    }
}
