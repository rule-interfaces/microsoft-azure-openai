public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateChatCompletionRequestResponseFormatResponseFormatJsonObject: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormatResponseFormatJsonObject.TypeValue

        public init() {
            self.type = .jsonObject
        }

        private init(type: Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormatResponseFormatJsonObject.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormatResponseFormatJsonObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateChatCompletionRequestResponseFormatResponseFormatJsonObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonObject = "json_object"
    }
}
