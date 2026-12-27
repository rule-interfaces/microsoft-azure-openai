public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatJsonObject: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseFormatJsonObject.TypeValue

        public init() {
            self.type = .jsonObject
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseFormatJsonObject.TypeValue) {
            self.type = type
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseFormatJsonObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseFormatJsonObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonObject = "json_object"
    }
}
