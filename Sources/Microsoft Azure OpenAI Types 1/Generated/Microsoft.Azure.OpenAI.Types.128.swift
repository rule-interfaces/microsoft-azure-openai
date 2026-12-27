public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalCustomDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.EvalCustomDataSourceConfig.TypeValue
        public var schema: JSON

        public init(schema: JSON) {
            self.schema = schema
            self.type = .custom
        }

        private init(type: Microsoft.Azure.OpenAI.EvalCustomDataSourceConfig.TypeValue, schema: JSON) {
            self.type = type
            self.schema = schema
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalCustomDataSourceConfig.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.EvalCustomDataSourceConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
