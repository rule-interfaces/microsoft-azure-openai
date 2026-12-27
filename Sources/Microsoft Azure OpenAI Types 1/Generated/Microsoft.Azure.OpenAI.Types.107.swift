public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationItemCompactionBody: Hashable, Sendable, JSON.Coded {
        public let type: Microsoft.Azure.OpenAI.ConversationItemCompactionBody.TypeValue
        public var id: String
        public var encryptedContent: String
        public var createdBy: String?

        public init(id: String, encryptedContent: String, createdBy: String? = nil) {
            self.id = id
            self.encryptedContent = encryptedContent
            self.createdBy = createdBy
            self.type = .compaction
        }

        private init(type: Microsoft.Azure.OpenAI.ConversationItemCompactionBody.TypeValue, id: String, encryptedContent: String, createdBy: String?) {
            self.type = type
            self.id = id
            self.encryptedContent = encryptedContent
            self.createdBy = createdBy
        }
    }
}

extension Microsoft.Azure.OpenAI.ConversationItemCompactionBody.TypeValue {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ConversationItemCompactionBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case compaction
    }
}
