public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEvalLogsDataSourceConfig: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.CreateEvalLogsDataSourceConfig.TypeValue
        public var metadata: JSON?

        public init(metadata: JSON? = nil) {
            self.metadata = metadata
            self.type = .logs
        }

        private init(type: Microsoft.Azure.OpenAI.CreateEvalLogsDataSourceConfig.TypeValue, metadata: JSON?) {
            self.type = type
            self.metadata = metadata
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateEvalLogsDataSourceConfig.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.CreateEvalLogsDataSourceConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logs
    }
}
