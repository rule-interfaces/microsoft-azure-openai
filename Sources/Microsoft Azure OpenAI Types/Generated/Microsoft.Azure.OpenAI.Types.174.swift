public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionResponseMessage: Hashable, Sendable, JSON.Coded {
        public let role: Microsoft.Azure.OpenAI.ChatCompletionResponseMessage.Role
        public var content: String?
        public var refusal: String?
        public var toolCalls: [Microsoft.Azure.OpenAI.ChatCompletionResponseMessage.ToolCalls]?
        public var annotations: [Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAnnotations]?
        public var functionCall: Microsoft.Azure.OpenAI.ChatCompletionResponseMessageFunctionCall?
        public var audio: Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAudio?
        public var reasoningContent: String?

        public init(
            content: String? = nil,
            refusal: String? = nil,
            toolCalls: [Microsoft.Azure.OpenAI.ChatCompletionResponseMessage.ToolCalls]? = nil,
            annotations: [Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAnnotations]? = nil,
            functionCall: Microsoft.Azure.OpenAI.ChatCompletionResponseMessageFunctionCall? = nil,
            audio: Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAudio? = nil,
            reasoningContent: String? = nil
        ) {
            self.content = content
            self.refusal = refusal
            self.toolCalls = toolCalls
            self.annotations = annotations
            self.functionCall = functionCall
            self.audio = audio
            self.reasoningContent = reasoningContent
            self.role = .assistant
        }

        private init(
            role: Microsoft.Azure.OpenAI.ChatCompletionResponseMessage.Role,
            content: String?,
            refusal: String?,
            toolCalls: [Microsoft.Azure.OpenAI.ChatCompletionResponseMessage.ToolCalls]?,
            annotations: [Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAnnotations]?,
            functionCall: Microsoft.Azure.OpenAI.ChatCompletionResponseMessageFunctionCall?,
            audio: Microsoft.Azure.OpenAI.ChatCompletionResponseMessageAudio?,
            reasoningContent: String?
        ) {
            self.role = role
            self.content = content
            self.refusal = refusal
            self.toolCalls = toolCalls
            self.annotations = annotations
            self.functionCall = functionCall
            self.audio = audio
            self.reasoningContent = reasoningContent
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionResponseMessage.ToolCalls {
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

extension Microsoft.Azure.OpenAI.ChatCompletionResponseMessage.Role {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionResponseMessage {
    public enum ToolCalls: Hashable, Sendable, JSON.Coded {
        indirect case chatCompletionMessageToolCall(Microsoft.Azure.OpenAI.ChatCompletionMessageToolCall)
        indirect case chatCompletionMessageCustomToolCall(Microsoft.Azure.OpenAI.ChatCompletionMessageCustomToolCall)
        case other(JSON)
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionResponseMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}
