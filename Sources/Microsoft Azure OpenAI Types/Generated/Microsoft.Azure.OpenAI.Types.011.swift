public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerListResource: Hashable, Sendable, JSON.Coded {
        public let object: Microsoft.Azure.OpenAI.ContainerListResource.Object
        public var data: [Microsoft.Azure.OpenAI.ContainerResource]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(data: [Microsoft.Azure.OpenAI.ContainerResource], firstId: String, lastId: String, hasMore: Bool) {
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
            self.object = .list
        }

        private init(object: Microsoft.Azure.OpenAI.ContainerListResource.Object, data: [Microsoft.Azure.OpenAI.ContainerResource], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}

extension Microsoft.Azure.OpenAI.ContainerListResource.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ContainerListResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
