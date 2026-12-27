public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Microsoft.Azure.OpenAI.ThreadObject.Object
        public var createdAt: Int64
        public var toolResources: Microsoft.Azure.OpenAI.ThreadObjectToolResources?
        public var metadata: JSON?

        public init(id: String, createdAt: Int64, toolResources: Microsoft.Azure.OpenAI.ThreadObjectToolResources? = nil, metadata: JSON? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.toolResources = toolResources
            self.metadata = metadata
            self.object = .thread
        }

        private init(id: String, object: Microsoft.Azure.OpenAI.ThreadObject.Object, createdAt: Int64, toolResources: Microsoft.Azure.OpenAI.ThreadObjectToolResources?, metadata: JSON?) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.toolResources = toolResources
            self.metadata = metadata
        }
    }
}

extension Microsoft.Azure.OpenAI.ThreadObject.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ThreadObject {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case thread
    }
}
