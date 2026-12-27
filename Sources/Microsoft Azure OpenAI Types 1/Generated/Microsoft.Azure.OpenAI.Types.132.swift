public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuningCheckpointPermission: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var projectId: String
        public let object: Microsoft.Azure.OpenAI.FineTuningCheckpointPermission.Object

        public init(id: String, createdAt: Int64, projectId: String) {
            self.id = id
            self.createdAt = createdAt
            self.projectId = projectId
            self.object = .checkpointPermission
        }

        private init(id: String, createdAt: Int64, projectId: String, object: Microsoft.Azure.OpenAI.FineTuningCheckpointPermission.Object) {
            self.id = id
            self.createdAt = createdAt
            self.projectId = projectId
            self.object = object
        }
    }
}

extension Microsoft.Azure.OpenAI.FineTuningCheckpointPermission.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.FineTuningCheckpointPermission {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case checkpointPermission = "checkpoint.permission"
    }
}
