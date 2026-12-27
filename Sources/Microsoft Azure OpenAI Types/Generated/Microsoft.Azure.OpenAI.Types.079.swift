public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatJsonSchema: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseFormatJsonSchema.TypeValue
        public var jsonSchema: Microsoft.Azure.OpenAI.ResponseFormatJsonSchemaJsonSchema

        public init(jsonSchema: Microsoft.Azure.OpenAI.ResponseFormatJsonSchemaJsonSchema) {
            self.jsonSchema = jsonSchema
            self.type = .jsonSchema
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseFormatJsonSchema.TypeValue, jsonSchema: Microsoft.Azure.OpenAI.ResponseFormatJsonSchemaJsonSchema) {
            self.type = type
            self.jsonSchema = jsonSchema
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseFormatJsonSchema.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseFormatJsonSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}
