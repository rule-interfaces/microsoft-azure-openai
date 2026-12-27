public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatJsonSchemaJsonSchema: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var schema: JSON?
        public var strict: Bool?

        public init(name: String, description: String? = nil, schema: JSON? = nil, strict: Bool? = nil) {
            self.name = name
            self.description = description
            self.schema = schema
            self.strict = strict
        }
    }
}
