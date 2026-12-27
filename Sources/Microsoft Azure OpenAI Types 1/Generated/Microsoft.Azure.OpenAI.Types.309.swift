public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextResponseFormatConfigurationResponseFormatText: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.TextResponseFormatConfigurationResponseFormatText.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: Microsoft.Azure.OpenAI.TextResponseFormatConfigurationResponseFormatText.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.TextResponseFormatConfigurationResponseFormatText.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.TextResponseFormatConfigurationResponseFormatText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
