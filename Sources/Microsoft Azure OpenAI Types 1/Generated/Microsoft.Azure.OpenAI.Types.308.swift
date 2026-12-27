public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextResponseFormatJsonSchema: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.TextResponseFormatJsonSchema.TypeValue
        public var name: String
        public var schema: JSON
        public var description: String?
        public var strict: Bool?

        public init(name: String, schema: JSON, description: String? = nil, strict: Bool? = nil) {
            self.name = name
            self.schema = schema
            self.description = description
            self.strict = strict
            self.type = .jsonSchema
        }

        private init(type: Microsoft.Azure.OpenAI.TextResponseFormatJsonSchema.TypeValue, name: String, schema: JSON, description: String?, strict: Bool?) {
            self.type = type
            self.name = name
            self.schema = schema
            self.description = description
            self.strict = strict
        }
    }
}

extension Microsoft.Azure.OpenAI.TextResponseFormatJsonSchema.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.TextResponseFormatJsonSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}
