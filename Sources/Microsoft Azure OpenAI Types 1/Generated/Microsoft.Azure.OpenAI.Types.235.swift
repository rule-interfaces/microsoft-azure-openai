public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreFileBatchObjectFileCounts: Hashable, Sendable, JSON.Coded {
        public var inProgress: Int64
        public var completed: Int64
        public var failed: Int64
        public var cancelled: Int64
        public var total: Int64

        public init(inProgress: Int64, completed: Int64, failed: Int64, cancelled: Int64, total: Int64) {
            self.inProgress = inProgress
            self.completed = completed
            self.failed = failed
            self.cancelled = cancelled
            self.total = total
        }
    }
}
