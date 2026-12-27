public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Microsoft.Azure.OpenAI.ConversationResource.Object
        public var metadata: JSON
        public var createdAt: Int64

        public init(id: String, metadata: JSON, createdAt: Int64) {
            self.id = id
            self.metadata = metadata
            self.createdAt = createdAt
            self.object = .conversation
        }

        private init(id: String, object: Microsoft.Azure.OpenAI.ConversationResource.Object, metadata: JSON, createdAt: Int64) {
            self.id = id
            self.object = object
            self.metadata = metadata
            self.createdAt = createdAt
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationResource.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversation
    }
}
