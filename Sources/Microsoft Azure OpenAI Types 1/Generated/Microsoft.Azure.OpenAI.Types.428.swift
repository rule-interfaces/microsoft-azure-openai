public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsCodeOutputLogsObject: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject.TypeValue
        public var logs: String

        public init(logs: String) {
            self.logs = logs
            self.type = .logs
        }

        private init(type: Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject.TypeValue, logs: String) {
            self.type = type
            self.logs = logs
        }
    }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.RunStepDetailsToolCallsCodeOutputLogsObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logs
    }
}
