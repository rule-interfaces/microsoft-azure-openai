public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatText: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseFormatText.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseFormatText.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseFormatText.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseFormatText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
