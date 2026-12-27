public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionStreamResponseDelta: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var functionCall: Microsoft.Azure.OpenAI.ChatCompletionStreamResponseDeltaFunctionCall?
        public var toolCalls: [Microsoft.Azure.OpenAI.ChatCompletionMessageToolCallChunk]?
        public var role: Microsoft.Azure.OpenAI.ChatCompletionStreamResponseDelta.Role?
        public var refusal: String?
        public var reasoningContent: String?

        public init(
            content: String? = nil,
            functionCall: Microsoft.Azure.OpenAI.ChatCompletionStreamResponseDeltaFunctionCall? = nil,
            toolCalls: [Microsoft.Azure.OpenAI.ChatCompletionMessageToolCallChunk]? = nil,
            role: Microsoft.Azure.OpenAI.ChatCompletionStreamResponseDelta.Role? = nil,
            refusal: String? = nil,
            reasoningContent: String? = nil
        ) {
            self.content = content
            self.functionCall = functionCall
            self.toolCalls = toolCalls
            self.role = role
            self.refusal = refusal
            self.reasoningContent = reasoningContent
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionStreamResponseDelta.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "developer": .developer
            case "system": .system
            case "user": .user
            case "assistant": .assistant
            case "tool": .tool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .developer: "developer"
        case .system: "system"
        case .user: "user"
        case .assistant: "assistant"
        case .tool: "tool"
        case .other(let value): value
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionStreamResponseDelta {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case developer
        case system
        case user
        case assistant
        case tool
        case other(String)
    }
}
