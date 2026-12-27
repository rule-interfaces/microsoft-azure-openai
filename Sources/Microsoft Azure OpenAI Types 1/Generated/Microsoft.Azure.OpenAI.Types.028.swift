public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteFineTuningCheckpointPermissionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Microsoft.Azure.OpenAI.DeleteFineTuningCheckpointPermissionResponse.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .checkpointPermission
        }

        private init(id: String, object: Microsoft.Azure.OpenAI.DeleteFineTuningCheckpointPermissionResponse.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension Microsoft.Azure.OpenAI.DeleteFineTuningCheckpointPermissionResponse.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.DeleteFineTuningCheckpointPermissionResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case checkpointPermission = "checkpoint.permission"
    }
}
