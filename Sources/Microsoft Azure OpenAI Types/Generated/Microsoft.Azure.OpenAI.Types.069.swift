public import JSON
public import JSON_Macros
public import Microsoft_Azure_OpenAI_Types_1

extension Microsoft.Azure.OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVectorStoreFileRequest: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam?
        public var attributes: JSON?

        public init(fileId: String, chunkingStrategy: Microsoft.Azure.OpenAI.ChunkingStrategyRequestParam? = nil, attributes: JSON? = nil) {
            self.fileId = fileId
            self.chunkingStrategy = chunkingStrategy
            self.attributes = attributes
        }
    }
}
