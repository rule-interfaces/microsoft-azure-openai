public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteVectorStoreResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool
        public let object: Microsoft.Azure.OpenAI.DeleteVectorStoreResponse.Object

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .vectorStoreDeleted
        }

        private init(id: String, deleted: Bool, object: Microsoft.Azure.OpenAI.DeleteVectorStoreResponse.Object) {
            self.id = id
            self.deleted = deleted
            self.object = object
        }
    }
}

extension Microsoft.Azure.OpenAI.DeleteVectorStoreResponse.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.DeleteVectorStoreResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vectorStoreDeleted = "vector_store.deleted"
    }
}
