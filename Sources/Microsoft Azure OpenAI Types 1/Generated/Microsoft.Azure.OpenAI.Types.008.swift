public import JSON
public import JSON_Macros

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerFileResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Microsoft.Azure.OpenAI.ContainerFileResource.Object
        public var containerId: String
        public var createdAt: Int64
        public var bytes: Int64
        public var path: String
        public var source: String

        public init(id: String, containerId: String, createdAt: Int64, bytes: Int64, path: String, source: String) {
            self.id = id
            self.containerId = containerId
            self.createdAt = createdAt
            self.bytes = bytes
            self.path = path
            self.source = source
            self.object = .containerFile
        }

        private init(id: String, object: Microsoft.Azure.OpenAI.ContainerFileResource.Object, containerId: String, createdAt: Int64, bytes: Int64, path: String, source: String) {
            self.id = id
            self.object = object
            self.containerId = containerId
            self.createdAt = createdAt
            self.bytes = bytes
            self.path = path
            self.source = source
        }
    }
}

extension Microsoft.Azure.OpenAI.ContainerFileResource.Object {
    public var description: String { rawValue }
}

extension Microsoft.Azure.OpenAI.ContainerFileResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerFile = "container.file"
    }
}
