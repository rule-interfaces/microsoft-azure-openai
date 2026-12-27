public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartRefusal: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartRefusal.TypeValue
        public var refusal: String

        public init(refusal: String) {
            self.refusal = refusal
            self.type = .refusal
        }

        private init(type: Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartRefusal.TypeValue, refusal: String) {
            self.type = type
            self.refusal = refusal
        }
    }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartRefusal.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ChatCompletionRequestMessageContentPartRefusal {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refusal
    }
}
