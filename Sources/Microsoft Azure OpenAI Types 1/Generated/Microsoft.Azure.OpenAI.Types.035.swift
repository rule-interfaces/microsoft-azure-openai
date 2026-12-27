public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteModelResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool
        public var object: String

        public init(id: String, deleted: Bool, object: String) {
            self.id = id
            self.deleted = deleted
            self.object = object
        }
    }
}

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateRequestGATracing: Hashable, Sendable, JSON.Coded {
        public var workflowName: String?
        public var groupId: String?
        public var metadata: JSON?

        public init(workflowName: String? = nil, groupId: String? = nil, metadata: JSON? = nil) {
            self.workflowName = workflowName
            self.groupId = groupId
            self.metadata = metadata
        }
    }
}
