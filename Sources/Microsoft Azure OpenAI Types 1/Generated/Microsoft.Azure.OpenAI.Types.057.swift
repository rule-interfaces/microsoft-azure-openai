public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMessageResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool
        public let object: Microsoft.Azure.OpenAI.DeleteMessageResponse.Object

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .threadMessageDeleted
        }

        private init(id: String, deleted: Bool, object: Microsoft.Azure.OpenAI.DeleteMessageResponse.Object) {
            self.id = id
            self.deleted = deleted
            self.object = object
        }
    }
}

extension Microsoft.Azure.OpenAI.DeleteMessageResponse.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.DeleteMessageResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threadMessageDeleted = "thread.message.deleted"
    }
}
