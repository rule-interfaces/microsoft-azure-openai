public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunResultCounts: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var errored: Int64
        public var failed: Int64
        public var passed: Int64

        public init(total: Int64, errored: Int64, failed: Int64, passed: Int64) {
            self.total = total
            self.errored = errored
            self.failed = failed
            self.passed = passed
        }
    }
}
