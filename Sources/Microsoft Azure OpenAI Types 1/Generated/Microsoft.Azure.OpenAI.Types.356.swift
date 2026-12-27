public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeParam: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.TypeParam.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .type
        }

        private init(type: Microsoft.Azure.OpenAI.TypeParam.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension Microsoft.Azure.OpenAI.TypeParam.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.TypeParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case type
    }
}
