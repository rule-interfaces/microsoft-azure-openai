public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeMCPToolExecutionError: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RealtimeMCPToolExecutionError.TypeValue
        public var message: String

        public init(message: String) {
            self.message = message
            self.type = .toolExecutionError
        }

        private init(type: Microsoft.Azure.OpenAI.RealtimeMCPToolExecutionError.TypeValue, message: String) {
            self.type = type
            self.message = message
        }
    }
}

extension Microsoft.Azure.OpenAI.RealtimeMCPToolExecutionError.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RealtimeMCPToolExecutionError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolExecutionError = "tool_execution_error"
    }
}
