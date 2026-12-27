public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolChatCompletions: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CustomToolChatCompletions.TypeValue
        public var custom: Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustom

        public init(custom: Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustom) {
            self.custom = custom
            self.type = .custom
        }

        private init(type: Microsoft.Azure.OpenAI.CustomToolChatCompletions.TypeValue, custom: Microsoft.Azure.OpenAI.CustomToolChatCompletionsCustom) {
            self.type = type
            self.custom = custom
        }
    }
}

extension Microsoft.Azure.OpenAI.CustomToolChatCompletions.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CustomToolChatCompletions {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
