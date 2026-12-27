public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalStoredCompletionsSource: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.EvalStoredCompletionsSource.TypeValue
        public var metadata: JSON?
        public var model: String?
        public var createdAfter: Int64?
        public var createdBefore: Int64?
        public var limit: Int64?

        public init(metadata: JSON? = nil, model: String? = nil, createdAfter: Int64? = nil, createdBefore: Int64? = nil, limit: Int64? = nil) {
            self.metadata = metadata
            self.model = model
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.limit = limit
            self.type = .storedCompletions
        }

        private init(type: Microsoft.Azure.OpenAI.EvalStoredCompletionsSource.TypeValue, metadata: JSON?, model: String?, createdAfter: Int64?, createdBefore: Int64?, limit: Int64?) {
            self.type = type
            self.metadata = metadata
            self.model = model
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.limit = limit
        }
    }
}

extension Microsoft.Azure.OpenAI.EvalStoredCompletionsSource.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.EvalStoredCompletionsSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case storedCompletions = "stored_completions"
    }
}
