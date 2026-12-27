public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateThreadRequestToolResourcesFileSearchVectorStores: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?
        public var chunkingStrategy: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStores.ChunkingStrategy?
        public var metadata: JSON?

        public init(fileIds: [String]? = nil, chunkingStrategy: Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStores.ChunkingStrategy? = nil, metadata: JSON? = nil) {
            self.fileIds = fileIds
            self.chunkingStrategy = chunkingStrategy
            self.metadata = metadata
        }
    }
}

extension Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStores.ChunkingStrategy {
    public static var coder: Microsoft.Azure.OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("static") {
                    return .createThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStatic(
                        try Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStatic.coder.parse(json: json)
                    )
                }
                if json.isObject && json["type"] == .string("auto") {
                    return .createThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyAuto(
                        try Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyAuto.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyAuto(let value):
                    try Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyAuto.coder.json(value)

                case .createThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStatic(let value):
                    try Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStatic.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStores {
    public enum ChunkingStrategy: Hashable, Sendable, JSON.Coded {
        indirect case createThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyAuto(Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyAuto)
        indirect case createThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStatic(Microsoft.Azure.OpenAI.CreateThreadRequestToolResourcesFileSearchVectorStoresChunkingStrategyStatic)
        case other(JSON)
    }
}
