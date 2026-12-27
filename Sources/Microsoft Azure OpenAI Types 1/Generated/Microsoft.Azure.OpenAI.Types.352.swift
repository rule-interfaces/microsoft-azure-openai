public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyPressAction: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.KeyPressAction.TypeValue
        public var keys: [String]

        public init(keys: [String]) {
            self.keys = keys
            self.type = .keypress
        }

        private init(type: Microsoft.Azure.OpenAI.KeyPressAction.TypeValue, keys: [String]) {
            self.type = type
            self.keys = keys
        }
    }
}

extension Microsoft.Azure.OpenAI.KeyPressAction.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.KeyPressAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keypress
    }
}
