public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalLogsDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.EvalLogsDataSourceConfig.TypeValue
        public var schema: JSON
        public var metadata: JSON?

        public init(schema: JSON, metadata: JSON? = nil) {
            self.schema = schema
            self.metadata = metadata
            self.type = .logs
        }

        private init(type: Microsoft.Azure.OpenAI.EvalLogsDataSourceConfig.TypeValue, schema: JSON, metadata: JSON?) {
            self.type = type
            self.schema = schema
            self.metadata = metadata
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalLogsDataSourceConfig.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.EvalLogsDataSourceConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logs
    }
}
