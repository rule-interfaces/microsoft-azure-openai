public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentRefusalContent: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.MessageContentRefusalContent.TypeValue
        public var refusal: String

        public init(refusal: String) {
            self.refusal = refusal
            self.type = .refusal
        }

        private init(type: Microsoft.Azure.OpenAI.MessageContentRefusalContent.TypeValue, refusal: String) {
            self.type = type
            self.refusal = refusal
        }
    }
}

extension Microsoft.Azure.OpenAI.MessageContentRefusalContent.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.MessageContentRefusalContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refusal
    }
}
