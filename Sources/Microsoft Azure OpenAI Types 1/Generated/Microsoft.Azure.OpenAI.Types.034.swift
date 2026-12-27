public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Model: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var created: Int64
        public let object: Microsoft.Azure.OpenAI.Model.Object
        public var ownedBy: String

        public init(id: String, created: Int64, ownedBy: String) {
            self.id = id
            self.created = created
            self.ownedBy = ownedBy
            self.object = .model
        }

        private init(id: String, created: Int64, object: Microsoft.Azure.OpenAI.Model.Object, ownedBy: String) {
            self.id = id
            self.created = created
            self.object = object
            self.ownedBy = ownedBy
        }
    }
}

extension Microsoft.Azure.OpenAI.Model.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.Model {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case model
    }
}
