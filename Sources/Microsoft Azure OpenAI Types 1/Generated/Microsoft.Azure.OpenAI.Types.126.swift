public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalRunPerTestingCriteriaResults: Hashable, Sendable, JSON.Coded {
        public var testingCriteria: String
        public var passed: Int64
        public var failed: Int64

        public init(testingCriteria: String, passed: Int64, failed: Int64) {
            self.testingCriteria = testingCriteria
            self.passed = passed
            self.failed = failed
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalApiError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}
