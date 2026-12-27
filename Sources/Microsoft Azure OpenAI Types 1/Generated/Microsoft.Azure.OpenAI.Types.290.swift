public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatJSONSchemaRequest: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ResponseFormatJSONSchemaRequest.TypeValue
        public var jsonSchema: JSON

        public init(jsonSchema: JSON) {
            self.jsonSchema = jsonSchema
            self.type = .jsonSchema
        }

        private init(type: Microsoft.Azure.OpenAI.ResponseFormatJSONSchemaRequest.TypeValue, jsonSchema: JSON) {
            self.type = type
            self.jsonSchema = jsonSchema
        }
    }
}

extension Microsoft.Azure.OpenAI.ResponseFormatJSONSchemaRequest.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ResponseFormatJSONSchemaRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}
