public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchErrors: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var data: [Microsoft.Azure.OpenAI.BatchError]?

        public init(object: String? = nil, data: [Microsoft.Azure.OpenAI.BatchError]? = nil) {
            self.object = object
            self.data = data
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchRequestCounts: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var completed: Int64
        public var failed: Int64

        public init(total: Int64, completed: Int64, failed: Int64) {
            self.total = total
            self.completed = completed
            self.failed = failed
        }
    }
}
