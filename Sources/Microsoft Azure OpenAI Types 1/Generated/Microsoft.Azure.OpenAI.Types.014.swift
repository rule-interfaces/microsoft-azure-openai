public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalCustomDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CreateEvalCustomDataSourceConfig.TypeValue
        public var itemSchema: JSON
        public var includeSampleSchema: Bool?

        public init(itemSchema: JSON, includeSampleSchema: Bool? = nil) {
            self.itemSchema = itemSchema
            self.includeSampleSchema = includeSampleSchema
            self.type = .custom
        }

        private init(type: Microsoft.Azure.OpenAI.CreateEvalCustomDataSourceConfig.TypeValue, itemSchema: JSON, includeSampleSchema: Bool?) {
            self.type = type
            self.itemSchema = itemSchema
            self.includeSampleSchema = includeSampleSchema
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalCustomDataSourceConfig.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateEvalCustomDataSourceConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
